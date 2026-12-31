import { afterAll, expect, spyOn, test } from "bun:test";
import { mkdirSync, mkdtempSync, writeFileSync } from "node:fs";
import { tmpdir } from "node:os";
import { join } from "node:path";
import { PreviewPortError, publishPreview, startPreviewServer } from "../../../impl/p_mcp_entry/mcp_preview_serve/mcp_preview_serve";
import { wrapWireframe } from "../../../impl/p_mcp_entry/mcp_playground_render/mcp_playground_render";

const dir = mkdtempSync(join(tmpdir(), "preview-"));
const ctx = {
  paths: { store_dir: join(dir, "s"), trace_path: join(dir, "t"), runs_dir: join(dir, "runs"), preview_dir: join(dir, "p") },
  preview_dir: join(dir, "p"),
  preview_port: 0,
  preview_origin: "",
  runs_dir: join(dir, "runs"),
};
const log = spyOn(console, "error").mockImplementation(() => {});
const server = startPreviewServer(ctx);
afterAll(() => {
  server.stop();
  log.mockRestore();
});
const get = (path: string, init?: RequestInit) => fetch(server.origin + path, init);
const origin = () => server.origin;
const post = (path: string, body: unknown, headers: Record<string, string> = {}) =>
  fetch(server.origin + path, {
    method: "POST",
    headers: { origin: origin(), "content-type": "application/json", ...headers },
    body: typeof body === "string" ? body : JSON.stringify(body),
  });

const P1 = "default-src 'self'; script-src 'self'; style-src 'self'; connect-src 'self'; img-src 'self' data:; frame-src 'self'; object-src 'none'; base-uri 'none'; form-action 'none'; frame-ancestors 'none'";
const P2 = "sandbox allow-scripts; default-src 'none'; script-src 'unsafe-inline'; style-src 'unsafe-inline'; img-src data:; connect-src 'none'; object-src 'none'; base-uri 'none'; form-action 'none'; frame-ancestors 'self'";

test("serves the playground and the sandboxed audit shell", async () => {
  expect(String(log.mock.calls[0]![0])).toContain("listening on http://127.0.0.1:");
  const play = await get("/preview/admin_shell_d12");
  expect(play.status).toBe(200);
  expect(play.headers.get("content-security-policy")).toBe(P1);
  expect(play.headers.get("x-content-type-options")).toBe("nosniff");
  const playHtml = await play.text();
  expect(playHtml).toContain("Live Playground");
  expect(playHtml).toContain('sandbox="allow-scripts"');
  expect(playHtml).not.toMatch(/<script(?![^>]*\ssrc=)/);

  const htmlRes = await get("/preview/admin_shell_d12?view=auto");
  expect(htmlRes.headers.get("content-security-policy")).toBe(P2);
  const html = await htmlRes.text();
  for (const mark of ['data-switch="error_denied"', 'id="conditions"', 'id="inspector"', 'id="diff"', 'id="guard"', "data-diff=added", "builtin_fixture"]) expect(html).toContain(mark);
  expect(html).not.toContain("<!--wf:after-->");
  const scripts = [...html.matchAll(/<script>([\s\S]*?)<\/script>/g)];
  expect(scripts).toHaveLength(2);
  for (const s of scripts) expect(() => new Function(s[1]!)).not.toThrow();

  const index = await get("/");
  expect(index.headers.get("content-security-policy")).toBe(P1);
  expect(await index.text()).toContain("/preview/admin_shell_d12");
  expect((await get("/playground")).headers.get("content-security-policy")).toBe(P1);
  expect((await get("/assets/playground.js")).headers.get("content-type")).toContain("text/javascript");
  const js = await (await get("/assets/playground.js")).text();
  expect(() => new Function(js)).not.toThrow();
});

test("maps bad requests and mutation guards", async () => {
  expect((await get("/preview/missing")).status).toBe(200);
  expect((await get("/preview/admin_shell_d12?view=candidate")).status).toBe(404);
  expect((await get("/preview/admin_shell_d12?view=x")).status).toBe(400);
  expect((await get("/preview/..%2f")).status).toBe(400);
  expect((await get("/other")).status).toBe(404);
  expect((await get("/", { method: "POST" })).status).toBe(405);
  expect((await get("/", { headers: { host: "evil.example" } })).status).toBe(403);

  const body = { page_id: "page_guard", user_story: "story" };
  expect((await fetch(server.origin + "/api/playground/runs", { method: "POST", headers: { "content-type": "application/json" }, body: JSON.stringify(body) })).status).toBe(403);
  expect((await post("/api/playground/runs", body, { origin: "https://evil.example" })).status).toBe(403);
  expect((await post("/api/playground/runs", body, { origin: "null" })).status).toBe(403);
  expect((await post("/api/playground/runs", body, { "sec-fetch-site": "cross-site" })).status).toBe(403);
  expect((await post("/api/playground/runs", body, { "content-type": "text/plain" })).status).toBe(415);
  expect((await post("/api/playground/runs", "x".repeat(262145))).status).toBe(413);
  expect((await get("/api/playground/runs/..%2f")).status).toBe(400);
});

test("publishes and serves inline renders", async () => {
  expect((await get("/preview/p1?view=inline")).status).toBe(404);
  const r = { ok: true as const, page_id: "p1", source: "inline" as const, candidate_id: null, html: "<!--wf:head--><!--wf:after-->" };
  const out = publishPreview({ ...ctx, preview_origin: server.origin }, r, "auto");
  const served = await fetch(out.url);
  expect(served.headers.get("content-security-policy")).toBe(P2);
  expect(await served.text()).toContain('id="audit"');
  expect(() => wrapWireframe({ ...r, html: "" })).toThrow("missing marker");
});

test("one shared SSE watcher per page", async () => {
  const started = spyOn(globalThis, "setInterval");
  const cleared = spyOn(globalThis, "clearInterval");
  const local = startPreviewServer({ ...ctx, preview_port: 0, preview_dir: join(dir, "sse"), paths: { ...ctx.paths, preview_dir: join(dir, "sse") } });
  try {
    const open = (page: string, signal: AbortSignal) => fetch(`${local.origin}/api/playground/preview/${page}/events`, { signal });
    const controllers = Array.from({ length: 20 }, () => new AbortController());
    const clients = await Promise.all(controllers.map((ac) => open("sse_page", ac.signal)));
    expect(clients[0]!.headers.get("content-type")).toContain("text/event-stream");
    expect(started.mock.calls.length).toBe(1);
    const ac3 = new AbortController();
    const c = await open("sse_other", ac3.signal);
    expect(started.mock.calls.length).toBe(2);
    for (const ac of controllers) ac.abort();
    ac3.abort();
    await Promise.allSettled([...clients.map((res) => res.body?.cancel()), c.body?.cancel()]);
    await new Promise((r) => setTimeout(r, 40));
    expect(cleared.mock.calls.length).toBeGreaterThanOrEqual(2);
    local.stop();
    expect(cleared.mock.calls.length).toBeGreaterThanOrEqual(2);
  } finally {
    started.mockRestore();
    cleared.mockRestore();
    local.stop();
  }
});

test("serves recorded rounds as JSON with nosniff", async () => {
  const pageDir = join(ctx.preview_dir, "json_page");
  mkdirSync(pageDir, { recursive: true });
  writeFileSync(join(pageDir, "manifest.json"), JSON.stringify({ page_id: "json_page", updated_at: "t", latest_round: 1, rounds: [{ round: 1, run_id: "run_j", file: "round_1.json", timestamp: "t", violation_count: 0, gap_count: 0, converged: false }] }));
  writeFileSync(join(pageDir, "round_1.json"), JSON.stringify({ spec: { label: "<script>alert(1)</script>" } }));
  const man = await get("/api/playground/preview/json_page/manifest");
  expect(man.status).toBe(200);
  expect(man.headers.get("x-content-type-options")).toBe("nosniff");
  const round = await get("/api/playground/preview/json_page/rounds/1");
  expect(round.headers.get("content-type")).toContain("application/json");
  expect(await round.text()).toContain("<script>alert(1)</script>");
  expect((await get("/api/playground/preview/json_page/rounds/2")).status).toBe(404);
});

test("fails loud when the port is taken", () => {
  expect(() => startPreviewServer({ ...ctx, preview_port: server.port })).toThrow(PreviewPortError);
  expect(String(log.mock.calls.at(-1)![0])).toContain(`Cannot bind preview server on 127.0.0.1:${server.port}`);
});
