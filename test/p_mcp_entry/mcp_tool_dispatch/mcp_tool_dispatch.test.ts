import { afterAll, beforeAll, expect, test } from "bun:test";
import { existsSync, mkdtempSync, writeFileSync } from "node:fs";
import { tmpdir } from "node:os";
import { join } from "node:path";
import { Client } from "@modelcontextprotocol/sdk/client/index.js";
import { InMemoryTransport } from "@modelcontextprotocol/sdk/inMemory.js";
import { McpServer } from "@modelcontextprotocol/sdk/server/mcp.js";
import { registerResources } from "../../../impl/p_mcp_entry/mcp_resource_serve/mcp_resource_serve";
import { registerTools } from "../../../impl/p_mcp_entry/mcp_tool_dispatch/mcp_tool_dispatch";

const dir = mkdtempSync(join(tmpdir(), "tools-"));
const client = new Client({ name: "t", version: "0" });
const prompts: string[] = [];
let fixture: any;

const call = async (name: string, args: any) => {
  const r: any = await client.callTool({ name, arguments: args });
  const text: string = r.content[0].text;
  return { isError: r.isError === true, text, body: text.startsWith("{") ? JSON.parse(text) : null };
};

const replies: Record<string, () => unknown> = {
  generator: () => ({ summary: "s", pages: [{ page_id: "admin_shell_d12", purpose: "p" }], zones: [{ zone_id: "top_bar", purpose: "p", actions: [] }], data_tables: [] }),
  critic: () => ({ gaps: [1, 2, 3, 4, 5].map((i) => ({ gap_id: `g${i}`, kind: "DEAD_END", rubric_id: "flow_complete", blocking: false, description: "d" })) }),
  compiler: () => {
    const spec = structuredClone(fixture);
    spec.spatial.zones[0].elements[0].label = "Changed";
    return { spec, e2e_scenarios: [1, 2, 3].map((i) => ({ scenario_id: `e${i}`, title: "t", steps: ["s"], expected: "x" })) };
  },
};

const model = Bun.serve({
  hostname: "127.0.0.1",
  port: 0,
  async fetch(req) {
    const b: any = await req.json();
    prompts.push(b.messages.at(-1).content);
    return Response.json({ id: "1", object: "chat.completion", created: 1, model: b.model, choices: [{ index: 0, message: { role: "assistant", content: JSON.stringify(replies[b.model]!()) }, finish_reason: "stop" }], usage: { prompt_tokens: 5, completion_tokens: 5, total_tokens: 10 } });
  },
});

beforeAll(async () => {
  const route = (model_id: string) => ({ provider: "openai_compatible", model_id, temperature: 0, base_url: `http://127.0.0.1:${model.port}/v1`, api_key_env: null });
  const cfg = join(dir, "models.json");
  writeFileSync(cfg, JSON.stringify({
    routes: { generator: route("generator"), critic: route("critic"), compiler: route("compiler") },
    limits: { timeout_ms: 5000, max_retries: 0, backoff_base_ms: 0, max_schema_repairs: 0, max_output_tokens: 1000, max_tokens_budget: 10000, max_rounds: 3 },
  }));
  process.env.MODELS_CONFIG_PATH = cfg;
  const ctx = {
    paths: { store_dir: join(dir, "specs"), trace_path: join(dir, "t.jsonl"), runs_dir: join(dir, "runs"), preview_dir: join(dir, "preview") },
    preview_dir: join(dir, "preview"),
    preview_port: 4173,
    preview_origin: "http://127.0.0.1:4173",
    runs_dir: join(dir, "runs"),
    design_dir: join(dir, "design"),
    handoff_dir: join(dir, "handoff"),
  };
  const server = new McpServer({ name: "s", version: "0" });
  registerTools(server, ctx);
  registerResources(server, ctx);
  const [a, b] = InMemoryTransport.createLinkedPair();
  await Promise.all([server.connect(a), client.connect(b)]);
  fixture = JSON.parse(((await client.readResource({ uri: "spec://pages/admin_shell_d12" })).contents[0] as { text: string }).text);
});

afterAll(async () => {
  delete process.env.MODELS_CONFIG_PATH;
  model.stop(true);
  await client.close();
});

test("registers all 11 canonical tools plus 4 legacy aliases", async () => {
  const names = (await client.listTools()).tools.map((t) => t.name).sort();
  expect(names).toEqual([
    "design_compile_css",
    "design_generate_theme",
    "design_propose_layout",
    "flow_commit_version",
    "flow_propose_story",
    "flow_record_round",
    "flow_resolve_scenarios",
    "flow_validate",
    "handoff_verify_join",
    "spec_commit_version",
    "spec_propose_story",
    "spec_render_wireframe",
    "spec_validate",
    "workflow_get_run",
    "workflow_resume_run",
  ]);
});


test("spec_validate and flow_validate default to iam_authz", async () => {
  expect((await call("spec_validate", { spec_json: fixture })).body.status).toBe("PASS");
  expect((await call("flow_validate", { spec_json: fixture })).body.status).toBe("PASS");
  const spec = structuredClone(fixture);
  delete spec.dictionary.fields.find((f: any) => f.deny_behavior).deny_behavior;
  const res = await call("spec_validate", { spec_json: JSON.stringify(spec) });
  expect(res.body.violations[0].rule_id).toBe("IAM_NONPUBLIC_REQUIRES_DENY_BEHAVIOR");
  expect((await call("spec_validate", { spec_json: spec, domain_packs: [] })).body.violations.some((v: any) => v.rule_id.startsWith("IAM_"))).toBe(false);
  expect((await call("spec_validate", { spec_json: "{" })).body.code).toBe("INVALID_INPUT");
});

test("spec_render_wireframe returns a path and URL", async () => {
  const r = await call("spec_render_wireframe", { page_id: "admin_shell_d12" });
  expect(r.body).toMatchObject({ ok: true, source: "builtin_fixture", url: "http://127.0.0.1:4173/preview/admin_shell_d12" });
  expect(existsSync(r.body.path)).toBe(true);
  expect((await call("spec_render_wireframe", { page_id: "admin_shell_d12", spec_json: fixture })).body.url).toEndWith("?view=inline");
  expect((await call("spec_render_wireframe", { page_id: "missing" })).isError).toBe(true);
});

test("Safeguard 3: both flow_commit_version and spec_commit_version reject missing or blank human_signoff_ref", async () => {
  const bad = await call("spec_propose_story", { page_id: "admin_shell_d12", user_story: "s", reference_artifacts: [{ kind: "nope", source: "s", content: "c" }] });
  expect(bad.isError).toBe(true);

  const r = await call("spec_propose_story", { page_id: "admin_shell_d12", user_story: "s", max_rounds: 1, reference_artifacts: [{ kind: "wireframe_note", source: "s", content: "ARTIFACT_MARK" }] });
  expect(r.body.status).toBe("CONVERGED");
  expect(prompts[0]).toContain("ARTIFACT_MARK");

  const candId = r.body.candidate.candidate_id;
  // Legacy spec_commit_version MUST reject missing/blank human_signoff_ref.
  const noSignLegacy = await call("spec_commit_version", { page_id: "admin_shell_d12", candidate_id: candId, reviewer: "me" });
  expect(noSignLegacy.isError).toBe(true);
  expect(noSignLegacy.body.code).toBe("ERR_MISSING_HUMAN_SIGNOFF");

  const blankSignFlow = await call("flow_commit_version", { page_id: "admin_shell_d12", candidate_id: candId, reviewer: "me", human_signoff_ref: "   " });
  expect(blankSignFlow.isError).toBe(true);
  expect(blankSignFlow.body.code).toBe("ERR_MISSING_HUMAN_SIGNOFF");

  // With valid human_signoff_ref, commit succeeds.
  const c = await call("spec_commit_version", { page_id: "admin_shell_d12", candidate_id: candId, reviewer: "me", human_signoff_ref: "PR-42-APPROVED" });
  expect(c.body).toMatchObject({ ok: true, version: 1 });
  expect((await call("spec_propose_story", { page_id: "admin_shell_d12", user_story: "s" })).body.status).toBe("CONVERGED");
});

test("dual-track Phase I flow: flow_propose_story -> workflow_get_run -> design_* -> handoff_verify_join", async () => {
  const runRes = await call("flow_propose_story", {
    page_id: "admin_shell_d12",
    user_story: "refine admin shell",
    max_rounds: 1,
    mode: "sync",
  });
  expect(runRes.isError).toBe(false);
  expect(runRes.body.run.status).toBe("AWAITING_HUMAN_SIGNOFF");

  const runId = runRes.body.run.run_id;
  const queried = await call("workflow_get_run", { run_id: runId });
  expect(queried.isError).toBe(false);
  expect(queried.body.run.run_id).toBe(runId);

  const theme = await call("design_generate_theme", { seed_hex: "#1d4ed8", theme_id: "corp_blue", brand_name: "Corp" });
  expect(theme.isError).toBe(false);
  expect(theme.body.theme.light.contrast_audit.passed).toBe(true);

  const layout = await call("design_propose_layout", { page_id: "admin_shell_d12", layout_archetype: "dual_rail_shell" });
  expect(layout.isError).toBe(false);
  expect(layout.body.lint.ok).toBe(true);

  const css = await call("design_compile_css", { theme_id: "corp_blue", page_id: "admin_shell_d12" });
  expect(css.isError).toBe(false);
  expect(css.body.manifest.lint_audit.passed).toBe(true);

  const joinRes = await call("handoff_verify_join", { page_id: "admin_shell_d12", theme_id: "corp_blue" });
  expect(joinRes.isError).toBe(false);
  expect(joinRes.body.ok).toBe(true);
  expect(joinRes.body.record.kit_status).toBe("DEFERRED_PHASE_II");
});

test("Cursor-as-Brain tools resolve scenarios and record a judged round", async () => {
  const resolved = await call("flow_resolve_scenarios", { page_id: "admin_shell_d12", round_index: 1, max_scenarios: 8 });
  expect(resolved.body.ok).toBe(true);
  expect(resolved.body.scenarios.length).toBeLessThanOrEqual(12);
  const again = await call("flow_resolve_scenarios", { page_id: "admin_shell_d12", round_index: 1, max_scenarios: 8 });
  expect(again.body.scenarios).toEqual(resolved.body.scenarios);

  const spec = structuredClone(fixture);
  const retry = await call("flow_record_round", {
    page_id: "admin_shell_d12",
    round_index: 1,
    candidate_spec: { spatial: { page_id: "admin_shell_d12" } },
    critic_gaps: [{ gap_id: "g1", kind: "DEAD_END", rubric_id: "flow_complete", blocking: true, description: "gap" }],
  });
  expect(retry.body.status).toBe("RETRY");
  expect(retry.body.round_diff).toBeDefined();
  const passed = await call("flow_record_round", {
    run_id: retry.body.run_id,
    page_id: "admin_shell_d12",
    round_index: 2,
    candidate_spec: spec,
    critic_gaps: [{ gap_id: "g1", kind: "DEAD_END", rubric_id: "flow_complete", blocking: false, description: "gap" }],
  });
  expect(passed.body.status).toBe("PASS");
  expect(passed.body.candidate_id).toBeTruthy();
  expect(passed.body.preview_url).toContain("/preview/admin_shell_d12");
});
