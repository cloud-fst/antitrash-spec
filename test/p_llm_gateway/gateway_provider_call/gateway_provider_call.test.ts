import { afterAll, expect, test } from "bun:test";
import { createProviderCall, UnmappedProviderError } from "../../../impl/p_llm_gateway/gateway_provider_call/gateway_provider_call";

let mode: number | "hang" = 200;
const hits: { path: string; auth: string | null; body: any }[] = [];
const server = Bun.serve({
  hostname: "127.0.0.1",
  port: 0,
  async fetch(req) {
    hits.push({ path: new URL(req.url).pathname, auth: req.headers.get("authorization"), body: await req.json() });
    if (mode === "hang") await Bun.sleep(400);
    if (mode !== 200) return Response.json({ error: { message: "leaked sk-test-secret", type: "x" } }, { status: mode === "hang" ? 500 : mode });
    return Response.json({ id: "1", object: "chat.completion", created: 1, model: "m", choices: [{ index: 0, message: { role: "assistant", content: "{}" }, finish_reason: "stop" }], usage: { prompt_tokens: 3, completion_tokens: 4, total_tokens: 7 } });
  },
});
afterAll(() => server.stop(true));

const base_url = `http://127.0.0.1:${server.port}/v1`;
const call = createProviderCall({ TEST_KEY: "sk-test-secret" });
const req = (route: any = {}, timeout_ms = 3000): any => ({
  route: { provider: "openai_compatible", model_id: "m", temperature: 0.2, base_url, api_key_env: "TEST_KEY", ...route },
  system_prompt: "sys", user_prompt: "usr", temperature: 0.2, timeout_ms, max_output_tokens: 50,
});

test("calls an OpenAI-compatible endpoint", async () => {
  mode = 200;
  expect(await call(req())).toEqual({ ok: true, text: "{}", usage: { tokens_in: 3, tokens_out: 4 } });
  expect(hits.at(-1)).toMatchObject({ path: "/v1/chat/completions", auth: "Bearer sk-test-secret" });
  expect(hits.at(-1)!.body.messages[0]).toEqual({ role: "system", content: "sys" });
});

test("classifies failures without leaking provider text", async () => {
  for (const [status, kind] of [[429, "retryable"], [502, "retryable"], [401, "rejected"]] as const) {
    mode = status;
    const res = await call(req());
    expect(res).toMatchObject({ ok: false, kind, status });
    expect(JSON.stringify(res)).not.toContain("sk-test-secret");
  }
  mode = "hang";
  expect(await call(req({}, 50))).toMatchObject({ kind: "timeout" });
  expect(await call(req({ base_url: "http://127.0.0.1:1/v1" }))).toMatchObject({ kind: "unavailable" });
});

test("dispatches gemini and anthropic", async () => {
  mode = 400;
  expect(await call(req({ provider: "gemini", model_id: "gemini-2.5-pro" }))).toMatchObject({ kind: "rejected", status: 400 });
  expect(hits.at(-1)!.path).toContain("gemini-2.5-pro");
  expect(await call(req({ provider: "anthropic", model_id: "claude-sonnet-4-5" }))).toMatchObject({ kind: "rejected", status: 400 });
  expect(hits.at(-1)!.path).toBe("/v1/messages");
});

test("rejects missing keys and unmapped providers", async () => {
  expect(await call(req({ api_key_env: "ABSENT" }))).toMatchObject({ kind: "misconfigured" });
  await expect(call(req({ provider: "acme" }))).rejects.toBeInstanceOf(UnmappedProviderError);
});
