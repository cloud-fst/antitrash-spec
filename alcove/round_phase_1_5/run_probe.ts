/** Phase 1.5 Alcove probe runner. Stdout is a short summary; details go to logs/. */
import { mkdirSync, mkdtempSync, readFileSync, writeFileSync, existsSync } from "node:fs";
import { tmpdir } from "node:os";
import { join, resolve } from "node:path";
import { Client } from "@modelcontextprotocol/sdk/client/index.js";
import { InMemoryTransport } from "@modelcontextprotocol/sdk/inMemory.js";
import { StdioClientTransport } from "@modelcontextprotocol/sdk/client/stdio.js";
import { McpServer } from "@modelcontextprotocol/sdk/server/mcp.js";
import { bootServer } from "../../impl/p_mcp_entry/mcp_server_boot/mcp_server_boot";
import { registerPrompts } from "../../impl/p_mcp_entry/mcp_prompt_serve/mcp_prompt_serve";
import { registerResources } from "../../impl/p_mcp_entry/mcp_resource_serve/mcp_resource_serve";
import { registerTools } from "../../impl/p_mcp_entry/mcp_tool_dispatch/mcp_tool_dispatch";
import { startPreviewServer } from "../../impl/p_mcp_entry/mcp_preview_serve/mcp_preview_serve";
import { readCommitted } from "../../impl/p_spec_core/spec_store_read/spec_store_read";

type Case = { name: string; ok: boolean; detail?: string };
type ProbeResult = {
  id: string;
  tier: string;
  wall_timeout_s: number;
  req_timeout_s: number;
  max_fail: number;
  dataset_pin: string;
  output_json: string;
  passed: number;
  failed: number;
  cases: Case[];
};

const ROOT = resolve(import.meta.dir, "../..");
const LOG_DIR = join(import.meta.dir, "logs");
const P1 = "default-src 'self'; script-src 'self'; style-src 'self'; connect-src 'self'; img-src 'self' data:; frame-src 'self'; object-src 'none'; base-uri 'none'; form-action 'none'; frame-ancestors 'none'";
const P2 = "sandbox allow-scripts; default-src 'none'; script-src 'unsafe-inline'; style-src 'unsafe-inline'; img-src data:; connect-src 'none'; object-src 'none'; base-uri 'none'; form-action 'none'; frame-ancestors 'self'";

function arg(name: string, fallback: string): string {
  const i = process.argv.indexOf(name);
  return i >= 0 && process.argv[i + 1] ? process.argv[i + 1]! : fallback;
}

const TIER = Number(arg("--tier", "0"));
const WALL = Number(arg("--wall-timeout", "0"));
const REQ = Number(arg("--req-timeout", "0"));
const MAX_FAIL = Number(arg("--max-fail", "0"));

function fail(cases: Case[], name: string, detail: string): void {
  cases.push({ name, ok: false, detail });
}
function pass(cases: Case[], name: string): void {
  cases.push({ name, ok: true });
}
async function check(cases: Case[], name: string, fn: () => Promise<void> | void): Promise<void> {
  try {
    await fn();
    pass(cases, name);
  } catch (err) {
    fail(cases, name, err instanceof Error ? err.message : String(err));
  }
}

function writeResult(result: ProbeResult): void {
  mkdirSync(LOG_DIR, { recursive: true });
  writeFileSync(join(ROOT, result.output_json), `${JSON.stringify(result, null, 2)}\n`);
}

function summarize(result: ProbeResult): void {
  const lines = [
    `${result.id} tier=${result.tier} passed=${result.passed} failed=${result.failed}`,
    ...result.cases.filter((c) => !c.ok).slice(0, 8).map((c) => `FAIL ${c.name}: ${c.detail ?? ""}`),
  ];
  for (const line of lines.slice(0, 50)) console.error(line);
}

async function withTimeout<T>(ms: number, work: Promise<T>): Promise<T> {
  let timer: ReturnType<typeof setTimeout> | undefined;
  try {
    return await Promise.race([
      work,
      new Promise<T>((_, reject) => {
        timer = setTimeout(() => reject(new Error(`wall timeout ${ms}ms`)), ms);
      }),
    ]);
  } finally {
    if (timer) clearTimeout(timer);
  }
}

function fixtureSpec(): any {
  return structuredClone(readCommitted("/nonexistent-store", "admin_shell_d12")!.spec);
}

async function t1Ioc(): Promise<ProbeResult> {
  const cases: Case[] = [];
  const dir = mkdtempSync(join(tmpdir(), "p15-t1-ioc-"));
  const ctx = {
    paths: { store_dir: join(dir, "specs"), trace_path: join(dir, "t.jsonl"), runs_dir: join(dir, "runs"), preview_dir: join(dir, "preview") },
    preview_dir: join(dir, "preview"),
    preview_port: 0,
    preview_origin: "http://127.0.0.1:4173",
    runs_dir: join(dir, "runs"),
    design_dir: join(dir, "design"),
    handoff_dir: join(dir, "handoff"),
  };
  const server = new McpServer({ name: "p15", version: "0" });
  registerResources(server, ctx);
  registerTools(server, ctx);
  registerPrompts(server, ctx);
  const client = new Client({ name: "t", version: "0" });
  const [a, b] = InMemoryTransport.createLinkedPair();
  await Promise.all([server.connect(a), client.connect(b)]);
  const call = async (name: string, args: Record<string, unknown>) => {
    const r: any = await client.callTool({ name, arguments: args });
    const text: string = r.content[0].text;
    return { isError: r.isError === true, body: text.startsWith("{") ? JSON.parse(text) : null };
  };
  try {
    await check(cases, "playbook", async () => {
      const prompt = await client.getPrompt({ name: "playbook_cursor_brain_loop", arguments: { page_id: "admin_shell_d12", max_rounds: "5" } });
      const text = (prompt.messages[0]!.content as { text: string }).text;
      if (!text.includes("flow_record_round") || !text.includes("human_signoff_ref")) throw new Error("playbook text incomplete");
    });
    await check(cases, "resolve deterministic", async () => {
      const one: any = await call("flow_resolve_scenarios", { page_id: "admin_shell_d12", round_index: 1 });
      const two: any = await call("flow_resolve_scenarios", { page_id: "admin_shell_d12", round_index: 1 });
      if (!one.body.ok || one.body.scenarios.length > 12) throw new Error("scenario cap");
      if (JSON.stringify(one.body.scenarios) !== JSON.stringify(two.body.scenarios)) throw new Error("scenarios drifted");
    });
    let runId = "";
    await check(cases, "round 1 retry", async () => {
      const retry: any = await call("flow_record_round", {
        page_id: "admin_shell_d12",
        round_index: 1,
        candidate_spec: { spatial: { page_id: "admin_shell_d12" } },
        critic_gaps: [{ gap_id: "g1", kind: "DEAD_END", rubric_id: "flow_complete", blocking: true, description: "gap" }],
      });
      if (retry.body.status !== "RETRY" || !retry.body.round_diff) throw new Error(JSON.stringify(retry.body));
      if (!existsSync(join(dir, "preview", "admin_shell_d12", "manifest.json"))) throw new Error("manifest missing");
      runId = retry.body.run_id;
    });
    let candidate = "";
    await check(cases, "round 2 pass", async () => {
      const passed: any = await call("flow_record_round", {
        run_id: runId,
        page_id: "admin_shell_d12",
        round_index: 2,
        candidate_spec: fixtureSpec(),
        critic_gaps: [{ gap_id: "g1", kind: "DEAD_END", rubric_id: "flow_complete", blocking: false, description: "gap" }],
      });
      if (passed.body.status !== "PASS" || !passed.body.candidate_id || !passed.body.round_diff) throw new Error(JSON.stringify(passed.body));
      candidate = passed.body.candidate_id;
    });
    await check(cases, "commit requires signoff", async () => {
      const denied: any = await call("flow_commit_version", { page_id: "admin_shell_d12", candidate_id: candidate, reviewer: "probe" });
      if (denied.body.code !== "ERR_MISSING_HUMAN_SIGNOFF") throw new Error(JSON.stringify(denied.body));
      const ok: any = await call("flow_commit_version", { page_id: "admin_shell_d12", candidate_id: candidate, reviewer: "probe", human_signoff_ref: "PROBE-OK" });
      if (!ok.body.ok) throw new Error(JSON.stringify(ok.body));
    });
  } finally {
    await client.close();
  }
  return finish("p15-01-probe-ioc-loop", "T1", 10, 2, 1, "ioc_loop_smoke_v1@local", "alcove/round_phase_1_5/logs/t1_ioc_loop.json", cases);
}

async function bootProc(dir: string) {
  const proc = Bun.spawn([process.execPath, join(ROOT, "impl/p_mcp_entry/mcp_server_boot/mcp_server_boot.ts")], {
    cwd: dir,
    env: { PATH: process.env.PATH ?? "", PREVIEW_PORT: "0", SPEC_STORE_DIR: join(dir, "specs"), RUN_STORE_DIR: join(dir, "runs"), PREVIEW_DIR: join(dir, "preview"), RUNTIME_LOG_PATH: join(dir, "runtime.log"), DESIGN_STORE_DIR: join(dir, "design"), HANDOFF_STORE_DIR: join(dir, "handoff") },
    stdin: "pipe",
    stdout: "pipe",
    stderr: "pipe",
  });
  const errReader = proc.stderr.getReader();
  let err = "";
  const deadline = Date.now() + 4000;
  while (!err.includes("listening on http://127.0.0.1:") && Date.now() < deadline) {
    const { value, done } = await errReader.read();
    if (done) break;
    err += new TextDecoder().decode(value);
  }
  const origin = /listening on (http:\/\/127\.0\.0\.1:\d+)/.exec(err)?.[1];
  if (!origin) throw new Error(`preview did not start: ${err}`);
  return { proc, origin, errReader, err };
}

async function t1Security(): Promise<ProbeResult> {
  const cases: Case[] = [];
  const dir = mkdtempSync(join(tmpdir(), "p15-t1-sec-"));
  const booted = await bootProc(dir);
  const origin = booted.origin;
  const port = origin.split(":").at(-1)!;
  const req = (path: string, init?: RequestInit) => fetch(origin + path, { ...init, signal: AbortSignal.timeout(REQ * 1000) });
  try {
    await check(cases, "stdout json-rpc only", async () => {
      booted.proc.stdin.write(`${JSON.stringify({ jsonrpc: "2.0", id: 1, method: "initialize", params: { protocolVersion: "2025-03-26", capabilities: {}, clientInfo: { name: "t", version: "0" } } })}\n`);
      booted.proc.stdin.flush();
      const reader = booted.proc.stdout.getReader();
      let out = "";
      const until = Date.now() + 2000;
      while (!out.includes("\n") && Date.now() < until) {
        const { value, done } = await reader.read();
        if (done) break;
        out += new TextDecoder().decode(value);
      }
      const line = out.trim().split("\n")[0] ?? "";
      const parsed = JSON.parse(line);
      if (parsed.jsonrpc !== "2.0" || parsed.id !== 1) throw new Error(line);
    });
    const post = (headers: Record<string, string>, body: string) =>
      req("/api/playground/runs", { method: "POST", headers, body });
    await check(cases, "mutation guards", async () => {
      const body = JSON.stringify({ page_id: "admin_shell_d12", user_story: "s" });
      if ((await post({ "content-type": "application/json" }, body)).status !== 403) throw new Error("missing origin");
      if ((await post({ origin: "https://evil.example", "content-type": "application/json" }, body)).status !== 403) throw new Error("evil origin");
      if ((await post({ origin: "http://127.0.0.1:9", "content-type": "application/json" }, body)).status !== 403) throw new Error("wrong port");
      if ((await req("/playground", { headers: { host: "evil.example" } })).status !== 403) throw new Error("bad host");
      if ((await post({ origin, "content-type": "text/plain" }, body)).status !== 415) throw new Error("content type");
      if ((await post({ origin, "content-type": "application/json" }, "x".repeat(262145))).status !== 413) throw new Error("body cap");
      if ((await req("/preview/..%2f")).status !== 400) throw new Error("page traversal");
      if ((await req("/api/playground/runs/..%2f")).status !== 400) throw new Error("run traversal");
      if ((await post({ origin: "null", "content-type": "application/json" }, body)).status !== 403) throw new Error("null origin");
    });
    await check(cases, "xss payload stays json", async () => {
      const server = new McpServer({ name: "xss", version: "0" });
      const previewDir = join(dir, "preview");
      registerTools(server, {
        paths: { store_dir: join(dir, "specs"), trace_path: join(dir, "t.jsonl"), runs_dir: join(dir, "runs"), preview_dir: previewDir },
        preview_dir: previewDir,
        preview_port: Number(port),
        preview_origin: origin,
        runs_dir: join(dir, "runs"),
      });
      const client = new Client({ name: "t", version: "0" });
      const [a, b] = InMemoryTransport.createLinkedPair();
      await Promise.all([server.connect(a), client.connect(b)]);
      const payload = "<script>alert(1)</script>";
      const rec: any = await client.callTool({
        name: "flow_record_round",
        arguments: {
          page_id: "xss_page",
          round_index: 1,
          candidate_spec: { spatial: { page_id: "xss_page", zones: [{ zone_id: "z1", label: payload, elements: [] }] } },
          critic_gaps: [{ gap_id: "g1", kind: "DEAD_END", rubric_id: "flow_complete", blocking: true, description: payload }],
        },
      });
      const body = JSON.parse(rec.content[0].text);
      if (!body.ok) throw new Error(JSON.stringify(body));
      const round = await req("/api/playground/preview/xss_page/rounds/1");
      if (round.headers.get("content-type")?.includes("application/json") !== true) throw new Error("not json");
      if (round.headers.get("x-content-type-options") !== "nosniff") throw new Error("nosniff");
      if (!(await round.text()).includes(payload)) throw new Error("payload missing");
      await client.close();
    });
    await check(cases, "csp and assets", async () => {
      const play = await req("/playground");
      const bound = await req("/preview/admin_shell_d12");
      if (play.headers.get("content-security-policy") !== P1 || bound.headers.get("content-security-policy") !== P1) throw new Error("P1");
      const html = await bound.text();
      if (/<script(?![^>]*\ssrc=)/.test(html) || html.includes("<style")) throw new Error("inline script");
      const js = await (await req("/assets/playground.js")).text();
      new Function(js);
      const view = await req("/preview/admin_shell_d12?view=auto");
      if (view.headers.get("content-security-policy") !== P2) throw new Error("P2");
      if (port.length === 0) throw new Error("port");
    });
  } finally {
    booted.proc.kill();
    await booted.proc.exited;
  }
  return finish("p15-02-probe-playground-security", "T1", 10, 2, 1, "playground_security_smoke_v1@local", "alcove/round_phase_1_5/logs/t1_playground_security.json", cases);
}

function mockModel(spec: any, state: { compilerCalls: number; failOnce: boolean; inflight: number; maxInflight: number; delayMs: number }) {
  return Bun.serve({
    hostname: "127.0.0.1",
    port: 0,
    async fetch(req) {
      state.inflight += 1;
      state.maxInflight = Math.max(state.maxInflight, state.inflight);
      try {
        if (state.delayMs) await Bun.sleep(state.delayMs);
        const b: any = await req.json();
        let content: unknown;
        if (b.model === "generator") {
          if (state.failOnce) {
            state.failOnce = false;
            return new Response("nope", { status: 500 });
          }
          content = { summary: "s", pages: [{ page_id: "admin_shell_d12", purpose: "p" }], zones: [{ zone_id: "top_bar", purpose: "p", actions: [] }], data_tables: [] };
        } else if (b.model === "critic") {
          content = { gaps: [1, 2, 3, 4, 5].map((i) => ({ gap_id: `g${i}`, kind: "DEAD_END", rubric_id: "flow_complete", blocking: false, description: "d" })) };
        } else {
          state.compilerCalls += 1;
          const next = structuredClone(spec);
          if (state.compilerCalls === 1) {
            const field = next.dictionary.fields.find((f: any) => f.deny_behavior);
            if (field) delete field.deny_behavior;
          }
          content = { spec: next, e2e_scenarios: [1, 2, 3].map((i) => ({ scenario_id: `e${i}`, title: "t", steps: ["s"], expected: "x" })) };
        }
        return Response.json({ id: "1", object: "chat.completion", created: 1, model: b.model, choices: [{ index: 0, message: { role: "assistant", content: JSON.stringify(content) }, finish_reason: "stop" }], usage: { prompt_tokens: 5, completion_tokens: 5, total_tokens: 10 } });
      } finally {
        state.inflight -= 1;
      }
    },
  });
}

function writeModels(dir: string, port: number): string {
  const route = (model_id: string) => ({ provider: "openai_compatible", model_id, temperature: 0, base_url: `http://127.0.0.1:${port}/v1`, api_key_env: null });
  const path = join(dir, "models.json");
  writeFileSync(path, JSON.stringify({
    routes: { generator: route("generator"), critic: route("critic"), compiler: route("compiler") },
    limits: { timeout_ms: 5000, max_retries: 0, backoff_base_ms: 0, max_schema_repairs: 0, max_output_tokens: 4000, max_tokens_budget: 100000, max_rounds: 3 },
  }));
  return path;
}

async function readSse(url: string, ms: number, signal: AbortSignal): Promise<string> {
  const res = await fetch(url, { signal });
  const reader = res.body!.getReader();
  let text = "";
  const end = Date.now() + ms;
  while (Date.now() < end) {
    const chunk = await Promise.race([
      reader.read(),
      Bun.sleep(Math.max(1, end - Date.now())).then(() => ({ done: true, value: undefined })),
    ]);
    if (chunk.done) break;
    if (chunk.value) text += new TextDecoder().decode(chunk.value);
  }
  try { await reader.cancel(); } catch { /* closed */ }
  return text;
}

async function t2(): Promise<ProbeResult> {
  const cases: Case[] = [];
  const dir = mkdtempSync(join(tmpdir(), "p15-t2-"));
  const spec = fixtureSpec();
  const state = { compilerCalls: 0, failOnce: true, inflight: 0, maxInflight: 0, delayMs: 0 };
  const model = mockModel(spec, state);
  const models = writeModels(dir, model.port!);
  process.env.MODELS_CONFIG_PATH = models;
  const log = console.error;
  console.error = () => {};
  const booted = await bootServer({
    PREVIEW_PORT: "0",
    SPEC_STORE_DIR: join(dir, "specs"),
    RUN_STORE_DIR: join(dir, "runs"),
    PREVIEW_DIR: join(dir, "preview"),
    RUNTIME_LOG_PATH: join(dir, "runtime.log"),
    MODELS_CONFIG_PATH: models,
  }, InMemoryTransport.createLinkedPair()[0]);
  console.error = log;
  const origin = booted.ctx.preview_origin;
  try {
    await check(cases, "sse idle 12s", async () => {
      const ac = new AbortController();
      const text = await readSse(`${origin}/api/playground/preview/admin_shell_d12/events`, 12000, ac.signal);
      ac.abort();
      if (!text.includes(": connected") && !text.includes(": ping")) throw new Error(`sse closed early: ${text.slice(0, 80)}`);
    });
    await check(cases, "async run sse and resume", async () => {
      const ac = new AbortController();
      const events: string[] = [];
      const pump = (async () => {
        const res = await fetch(`${origin}/api/playground/preview/admin_shell_d12/events`, { signal: ac.signal });
        const reader = res.body!.getReader();
        while (true) {
          const { value, done } = await reader.read();
          if (done) break;
          events.push(new TextDecoder().decode(value));
        }
      })().catch(() => {});
      const started = await fetch(`${origin}/api/playground/runs`, {
        method: "POST",
        headers: { origin, "content-type": "application/json" },
        body: JSON.stringify({ page_id: "admin_shell_d12", user_story: "probe", max_rounds: 3 }),
      });
      const body: any = await started.json();
      if (started.status !== 202) throw new Error(JSON.stringify(body));
      const until = Date.now() + 15000;
      let run: any = null;
      while (Date.now() < until) {
        const got: any = await (await fetch(`${origin}/api/playground/runs/${body.run_id}`)).json();
        run = got.run;
        if (run && run.status !== "RUNNING") break;
        await Bun.sleep(100);
      }
      if (!run || run.status === "RUNNING") throw new Error("run stayed RUNNING");
      if (run.status === "ABORTED" || run.status === "FAILED" || run.status === "PAUSED") {
        const resumed = await fetch(`${origin}/api/playground/runs/${body.run_id}/resume`, {
          method: "POST",
          headers: { origin, "content-type": "application/json" },
          body: "{}",
        });
        if (!resumed.ok) throw new Error(`resume ${resumed.status} ${await resumed.text()}`);
        const wait = Date.now() + 15000;
        while (Date.now() < wait) {
          const got: any = await (await fetch(`${origin}/api/playground/runs/${body.run_id}`)).json();
          run = got.run;
          if (run && run.status !== "RUNNING") break;
          await Bun.sleep(100);
        }
      }
      if (run.status !== "AWAITING_HUMAN_SIGNOFF") throw new Error(`status ${run.status}`);
      const man: any = await (await fetch(`${origin}/api/playground/preview/admin_shell_d12/manifest`)).json();
      if (!man.rounds?.length) throw new Error("no rounds");
      const sseUntil = Date.now() + 3000;
      while (Date.now() < sseUntil && !events.join("").includes("round_updated")) await Bun.sleep(50);
      ac.abort();
      await pump;
      if (!events.join("").includes("round_updated")) throw new Error("no sse round_updated");
    });
    await check(cases, "external round sse", async () => {
      const transport = new StdioClientTransport({ command: process.execPath, args: [] });
      void transport;
      const server = new McpServer({ name: "ext", version: "0" });
      registerTools(server, booted.ctx);
      const client = new Client({ name: "t", version: "0" });
      const [a, b] = InMemoryTransport.createLinkedPair();
      await Promise.all([server.connect(a), client.connect(b)]);
      const ac = new AbortController();
      const chunks: string[] = [];
      const pump = (async () => {
        const res = await fetch(`${origin}/api/playground/preview/page_ext/events`, { signal: ac.signal });
        const reader = res.body!.getReader();
        while (true) {
          const { value, done } = await reader.read();
          if (done) break;
          chunks.push(new TextDecoder().decode(value));
        }
      })().catch(() => {});
      await Bun.sleep(200);
      const rec: any = await client.callTool({
        name: "flow_record_round",
        arguments: {
          page_id: "page_ext",
          round_index: 1,
          candidate_spec: { spatial: { page_id: "page_ext" } },
          critic_gaps: [{ gap_id: "g1", kind: "DEAD_END", rubric_id: "flow_complete", blocking: true, description: "gap" }],
        },
      });
      const parsed = JSON.parse(rec.content[0].text);
      if (!parsed.ok) throw new Error(JSON.stringify(parsed));
      const sseUntil = Date.now() + 3000;
      while (Date.now() < sseUntil && !chunks.join("").includes("round_updated")) await Bun.sleep(50);
      ac.abort();
      await pump;
      await client.close();
      if (!chunks.join("").includes("round_updated")) throw new Error("external sse missing");
    });
  } finally {
    await booted.close();
    model.stop(true);
    delete process.env.MODELS_CONFIG_PATH;
  }
  return finish("p15-03-probe-dual-mode-sse", "T2", 120, 5, 5, "dual_mode_sse_conformance_v1@local", "alcove/round_phase_1_5/logs/t2_dual_mode_sse.json", cases);
}

async function t3(): Promise<ProbeResult> {
  const cases: Case[] = [];
  const dir = mkdtempSync(join(tmpdir(), "p15-t3-"));
  const spec = fixtureSpec();
  const state = { compilerCalls: 99, failOnce: false, inflight: 0, maxInflight: 0, delayMs: 120 };
  const model = mockModel(spec, state);
  const models = writeModels(dir, model.port!);
  process.env.MODELS_CONFIG_PATH = models;
  const prevErr = console.error;
  console.error = () => {};
  const booted = await bootServer({
    PREVIEW_PORT: "0",
    SPEC_STORE_DIR: join(dir, "specs"),
    RUN_STORE_DIR: join(dir, "runs"),
    PREVIEW_DIR: join(dir, "preview"),
    RUNTIME_LOG_PATH: join(dir, "runtime.log"),
    MODELS_CONFIG_PATH: models,
  }, InMemoryTransport.createLinkedPair()[0]);
  console.error = prevErr;
  const origin = booted.ctx.preview_origin;
  const post = (path: string, body: unknown) => fetch(origin + path, { method: "POST", headers: { origin, "content-type": "application/json" }, body: JSON.stringify(body) });
  try {
    await check(cases, "16 colliding writers", async () => {
      const started: any = await (await post("/api/playground/runs", { page_id: "admin_shell_d12", user_story: "chaos", max_rounds: 2 })).json();
      const transportServer = new McpServer({ name: "w", version: "0" });
      registerTools(transportServer, booted.ctx);
      const client = new Client({ name: "t", version: "0" });
      const [a, b] = InMemoryTransport.createLinkedPair();
      await Promise.all([transportServer.connect(a), client.connect(b)]);
      const results = await Promise.all(Array.from({ length: 16 }, () => client.callTool({
        name: "flow_record_round",
        arguments: { run_id: started.run_id, page_id: "admin_shell_d12", round_index: 1, candidate_spec: spec, critic_gaps: [] },
      })));
      const bodies = results.map((r: any) => JSON.parse(r.content[0].text));
      const active = bodies.filter((x) => x.code === "ERR_RUN_ALREADY_ACTIVE" || x.error?.code === "ERR_RUN_ALREADY_ACTIVE" || x.code === "ERR_RUN_DRIVER_MISMATCH");
      if (active.length < 15) throw new Error(`expected collisions, got ${JSON.stringify(bodies.map((x) => x.code ?? x.status))}`);
      JSON.parse(readFileSync(join(dir, "runs", started.run_id, "state.json"), "utf8"));
      await client.close();
      const wait = Date.now() + 8000;
      while (Date.now() < wait) {
        const got: any = await (await fetch(`${origin}/api/playground/runs/${started.run_id}`)).json();
        if (got.run?.status !== "RUNNING") break;
        await Bun.sleep(50);
      }
    });
    await check(cases, "16 starts one page", async () => {
      state.delayMs = 150;
      const results = await Promise.all(Array.from({ length: 16 }, () => post("/api/playground/runs", { page_id: "page_same", user_story: "chaos", max_rounds: 1 })));
      const codes = await Promise.all(results.map(async (r) => ({ status: r.status, body: await r.json() })));
      if (codes.filter((c) => c.status === 202).length !== 1) throw new Error(JSON.stringify(codes.map((c) => c.status)));
      if (codes.filter((c) => c.status === 409).length !== 15) throw new Error("expected 15 conflicts");
      await Bun.sleep(2000);
    });
    await check(cases, "cap of 4", async () => {
      state.delayMs = 200;
      state.maxInflight = 0;
      const results = await Promise.all(Array.from({ length: 16 }, (_, i) => post("/api/playground/runs", { page_id: `cap_${i}`, user_story: "chaos", max_rounds: 1 })));
      const statuses = results.map((r) => r.status);
      if (statuses.filter((s) => s === 202).length !== 4) throw new Error(statuses.join(","));
      if (statuses.filter((s) => s === 429).length !== 12) throw new Error(statuses.join(","));
      if (state.maxInflight > 4) throw new Error(`inflight ${state.maxInflight}`);
      await Bun.sleep(3000);
      const again = await post("/api/playground/runs", { page_id: "cap_free", user_story: "chaos", max_rounds: 1 });
      if (again.status !== 202) throw new Error(`slot not freed ${again.status}`);
      await Bun.sleep(2000);
    });
    await check(cases, "16 external round writers", async () => {
      state.delayMs = 0;
      const server = new McpServer({ name: "e", version: "0" });
      registerTools(server, booted.ctx);
      const client = new Client({ name: "t", version: "0" });
      const [a, b] = InMemoryTransport.createLinkedPair();
      await Promise.all([server.connect(a), client.connect(b)]);
      const first: any = await client.callTool({ name: "flow_record_round", arguments: { page_id: "page_ord", round_index: 1, candidate_spec: { spatial: { page_id: "page_ord" } }, critic_gaps: [{ gap_id: "g1", kind: "DEAD_END", rubric_id: "flow_complete", blocking: true, description: "d" }] } });
      const runId = JSON.parse(first.content[0].text).run_id;
      const raced = await Promise.all(Array.from({ length: 16 }, () => client.callTool({ name: "flow_record_round", arguments: { run_id: runId, page_id: "page_ord", round_index: 2, candidate_spec: { spatial: { page_id: "page_ord" } }, critic_gaps: [{ gap_id: "g1", kind: "DEAD_END", rubric_id: "flow_complete", blocking: true, description: "d" }] } })));
      const bodies = raced.map((r: any) => JSON.parse(r.content[0].text));
      if (bodies.filter((x) => x.ok).length !== 1) throw new Error(JSON.stringify(bodies.map((x) => x.code ?? x.status)));
      if (bodies.filter((x) => x.code === "ERR_ROUND_OUT_OF_ORDER" || x.code === "ERR_RUN_ALREADY_ACTIVE").length !== 15) throw new Error("order");
      JSON.parse(readFileSync(join(dir, "preview", "page_ord", "manifest.json"), "utf8"));
      await client.close();
    });
    await check(cases, "live pid and sigkill takeover", async () => {
      const runs = join(dir, "runs");
      const runId = "run_live_pid";
      mkdirSync(join(runs, runId), { recursive: true });
      const child = Bun.spawn([process.execPath, "-e", "setInterval(() => {}, 1000)"], { stdout: "ignore", stderr: "ignore" });
      const record = {
        run_id: runId, page_id: "page_pid", mode: "sync", status: "RUNNING", stage: "AUDIT", owner_pid: child.pid,
        created_at: "2026-12-30T00:00:00.000Z", updated_at: "2026-12-30T00:00:00.000Z", last_completed_round: 1, max_rounds: 3,
        resume_count: 0, tokens_used: 10, max_tokens_budget: 10000,
        request: { page_id: "page_pid", user_story: "story", max_rounds: 3, reference_artifacts: [] },
        checkpoint: { round: 1, spec: { spatial: { page_id: "page_pid" } }, audit: { round: 1, calls: [], gaps: [], violations: [], converged: false }, violations: [], gaps: [], feedback: null },
        final_result: null, last_error: null, driver_source: "api_mock_sync",
      };
      writeFileSync(join(runs, runId, "state.json"), `${JSON.stringify(record, null, 2)}\n`);
      const blocked = await post(`/api/playground/runs/${runId}/resume`, {});
      const blockedBody: any = await blocked.json();
      if (blockedBody.error?.code !== "ERR_RUN_ALREADY_ACTIVE") throw new Error(JSON.stringify(blockedBody));
      child.kill(9);
      await child.exited;
      state.delayMs = 0;
      const resumed = await post(`/api/playground/runs/${runId}/resume`, {});
      const resumedBody: any = await resumed.json();
      if (!resumed.ok) throw new Error(JSON.stringify(resumedBody));
      const wait = Date.now() + 10000;
      let status = resumedBody.run?.status;
      while (Date.now() < wait && status === "RUNNING") {
        const got: any = await (await fetch(`${origin}/api/playground/runs/${runId}`)).json();
        status = got.run?.status;
        await Bun.sleep(50);
      }
      if (status === "RUNNING") throw new Error("takeover stuck");
    });
    await check(cases, "corrupt state", async () => {
      const runId = "run_corrupt";
      mkdirSync(join(dir, "runs", runId), { recursive: true });
      writeFileSync(join(dir, "runs", runId, "state.json"), "{");
      const got = await fetch(`${origin}/api/playground/runs/${runId}`);
      const body: any = await got.json();
      if (body.error?.code !== "RUN_STATE_CORRUPT") throw new Error(JSON.stringify(body));
    });
    await check(cases, "20 client sse churn", async () => {
      const started = spyCount();
      const local = startPreviewServer({ ...booted.ctx, preview_port: 0 });
      try {
        const controllers = Array.from({ length: 20 }, () => new AbortController());
        await Promise.all(controllers.map((ac) => fetch(`${local.origin}/api/playground/preview/churn/events`, { signal: ac.signal })));
        if (started.live() !== 1) throw new Error(`timers ${started.live()}`);
        for (const ac of controllers) ac.abort();
        await Bun.sleep(50);
        if (started.live() !== 0) throw new Error(`timers after abort ${started.live()}`);
        local.stop();
      } finally {
        started.restore();
        local.stop();
      }
    });
  } finally {
    await booted.close();
    model.stop(true);
    delete process.env.MODELS_CONFIG_PATH;
  }
  return finish("p15-04-probe-chaos-concurrency", "T3", 60, 10, 1, "chaos_concurrency_v1@local", "alcove/round_phase_1_5/logs/t3_chaos_concurrency.json", cases);
}

function spyCount() {
  const origSet = globalThis.setInterval;
  const origClear = globalThis.clearInterval;
  const live = new Set<unknown>();
  globalThis.setInterval = ((handler: TimerHandler, ms?: number, ...args: unknown[]) => {
    const id = origSet(handler as never, ms, ...(args as []));
    live.add(id);
    return id;
  }) as typeof setInterval;
  globalThis.clearInterval = ((id?: unknown) => {
    live.delete(id);
    return origClear(id as never);
  }) as typeof clearInterval;
  return {
    live: () => live.size,
    restore: () => {
      globalThis.setInterval = origSet;
      globalThis.clearInterval = origClear;
    },
  };
}

function finish(id: string, tier: string, wall: number, req: number, maxFail: number, pin: string, output: string, cases: Case[]): ProbeResult {
  const failed = cases.filter((c) => !c.ok).length;
  return { id, tier, wall_timeout_s: wall, req_timeout_s: req, max_fail: maxFail, dataset_pin: pin, output_json: output, passed: cases.length - failed, failed, cases };
}

async function main(): Promise<void> {
  if (![1, 2, 3].includes(TIER) || WALL <= 0 || REQ <= 0 || MAX_FAIL <= 0) {
    console.error("usage: run_probe.ts --tier {1,2,3} --wall-timeout N --req-timeout N --max-fail N");
    process.exit(2);
  }
  const started = Date.now();
  const results: ProbeResult[] = [];
  if (TIER === 1) {
    results.push(await withTimeout(WALL * 1000, t1Ioc()));
    results.push(await withTimeout(WALL * 1000, t1Security()));
  } else if (TIER === 2) {
    for (const file of ["t1_ioc_loop.json", "t1_playground_security.json"]) {
      const prev = JSON.parse(readFileSync(join(LOG_DIR, file), "utf8")) as ProbeResult;
      if (prev.failed !== 0) throw new Error(`${file} failed`);
    }
    results.push(await withTimeout(WALL * 1000, t2()));
  } else {
    const prev = JSON.parse(readFileSync(join(LOG_DIR, "t2_dual_mode_sse.json"), "utf8")) as ProbeResult;
    if (prev.failed !== 0) throw new Error("t2 failed");
    results.push(await withTimeout(WALL * 1000, t3()));
  }
  let failed = 0;
  for (const result of results) {
    writeResult(result);
    summarize(result);
    failed += result.failed;
  }
  console.error(`elapsed_ms=${Date.now() - started}`);
  if (failed > MAX_FAIL || failed > 0) process.exit(1);
}

await main();
