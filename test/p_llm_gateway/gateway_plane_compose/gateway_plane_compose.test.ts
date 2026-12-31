import { afterEach, expect, test } from "bun:test";
import { mkdtempSync, readFileSync, writeFileSync } from "node:fs";
import { tmpdir } from "node:os";
import { join } from "node:path";
import * as compose from "../../../impl/p_llm_gateway/gateway_plane_compose/gateway_plane_compose";
import { exampleGatewayConfig } from "../../../impl/p_llm_gateway/gateway_route_load/gateway_route_load";

const saved = process.env.MODELS_CONFIG_PATH;
afterEach(() => {
  if (saved === undefined) delete process.env.MODELS_CONFIG_PATH;
  else process.env.MODELS_CONFIG_PATH = saved;
});
const req = (trace_path: string): any => ({ role: "generator", system_prompt: "s", user_prompt: "u", json_schema: { type: "object" }, temperature: null, budget: { round: 1, tokens_used: 0 }, trace_path });

test("exposes only invokeStructured", () => {
  expect(Object.keys(compose)).toEqual(["invokeStructured"]);
});

test("reports missing config and throws on unmapped roles", async () => {
  delete process.env.MODELS_CONFIG_PATH;
  expect(await compose.invokeStructured(req("x"))).toMatchObject({ ok: false, code: "CONFIG_INVALID" });
  await expect(compose.invokeStructured({ ...req("x"), role: "poet" })).rejects.toThrow("Unmapped gateway role");
});

test("runs a configured call end to end against a loopback stub", async () => {
  const server = Bun.serve({ hostname: "127.0.0.1", port: 0, fetch: () => Response.json({ id: "1", object: "chat.completion", created: 1, model: "m", choices: [{ index: 0, message: { role: "assistant", content: '{"a":1}' }, finish_reason: "stop" }], usage: { prompt_tokens: 3, completion_tokens: 4, total_tokens: 7 } }) });
  const dir = mkdtempSync(join(tmpdir(), "gw-"));
  const cfg: any = structuredClone(exampleGatewayConfig());
  cfg.routes.generator.base_url = `http://127.0.0.1:${server.port}/v1`;
  process.env.MODELS_CONFIG_PATH = join(dir, "m.json");
  writeFileSync(process.env.MODELS_CONFIG_PATH, JSON.stringify(cfg));
  try {
    expect(await compose.invokeStructured(req(join(dir, "t.jsonl")))).toMatchObject({ ok: true, data: { a: 1 } });
    expect(JSON.parse(readFileSync(join(dir, "t.jsonl"), "utf8"))).toMatchObject({ role: "generator", tokens_in: 3 });
  } finally {
    server.stop(true);
  }
});
