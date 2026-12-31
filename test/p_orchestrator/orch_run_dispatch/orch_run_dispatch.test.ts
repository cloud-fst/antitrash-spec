import { expect, test } from "bun:test";
import { existsSync, mkdtempSync, rmSync } from "node:fs";
import { tmpdir } from "node:os";
import { join } from "node:path";
import type { DispatcherDeps } from "../../../impl/p_orchestrator/orch_pipeline_port/orch_pipeline_port";
import { assemblePrompt } from "../../../impl/p_orchestrator/orch_prompt_assemble/orch_prompt_assemble";
import { createRunDispatcher } from "../../../impl/p_orchestrator/orch_run_dispatch/orch_run_dispatch";
import { createRunStore } from "../../../impl/p_orchestrator/orch_run_store/orch_run_store";
import { resolveScenarios } from "../../../impl/p_orchestrator/orch_scenario_load/orch_scenario_load";
import { loadLoopSkillPack } from "../../../impl/p_orchestrator/orch_skill_load/orch_skill_load";
import { writeRoundSnapshot } from "../../../impl/p_orchestrator/orch_snapshot_write/orch_snapshot_write";

function makeFakeDeps(opts: {
  delayMs?: number;
  failRound?: number;
  tokensPerCall?: number;
  onInvoke?: () => void;
}): DispatcherDeps {
  const validSpec = {
    schema_version: "1",
    spatial: {
      page_id: "page_a",
      title: "Page A",
      route_pattern: "/a",
      inherits_base_shell: true,
      zones: [{ zone_id: "z1", component: "data_table", label: "Z1", elements: [{ element_id: "e1", kind: "heading", label: "H" }] }],
    },
    dictionary: { fields: [] },
    discrete_states: {
      zones: [{
        zone_id: "z1",
        states: {
          loading: { visible_elements: ["e1"], has_manual_retry: false, aria_live_mode: "polite" },
          empty: { visible_elements: ["e1"], has_manual_retry: false, aria_live_mode: "off" },
          ready: { visible_elements: ["e1"], has_manual_retry: false, aria_live_mode: "off" },
          error_denied: { visible_elements: ["e1"], has_manual_retry: false, aria_live_mode: "assertive" },
          error_unavailable: { visible_elements: ["e1"], has_manual_retry: true, aria_live_mode: "assertive" },
        },
      }],
    },
    transitions: { transitions: [] },
    navigation: { required_context: [], url_search_params: [], cold_start_invariant: { on_empty_context: "not_applicable", max_url_replaces: 0 } },
  };
  const tok = opts.tokensPerCall ?? 100;
  const invoke: DispatcherDeps["invoke"] = async (req): ReturnType<DispatcherDeps["invoke"]> => {
    opts.onInvoke?.();
    if (opts.delayMs) await new Promise((r) => setTimeout(r, opts.delayMs));
    if (opts.failRound === req.budget.round && req.role === "generator") {
      return { ok: false, code: "TIMEOUT", message: "boom", usage: { tokens_in: tok, tokens_out: 0 } };
    }
    if (req.role === "generator") {
      return { ok: true, model_id: "m", usage: { tokens_in: tok, tokens_out: tok }, latency_ms: 1, data: { summary: "s", pages: [{ page_id: "page_a", purpose: "p" }], zones: [{ zone_id: "z1", purpose: "p", actions: [] }], data_tables: [] } as never };
    }
    if (req.role === "critic") {
      return { ok: true, model_id: "m", usage: { tokens_in: tok, tokens_out: tok }, latency_ms: 1, data: { gaps: [1, 2, 3, 4, 5].map((i) => ({ gap_id: `g${i}`, kind: "DEAD_END", rubric_id: "flow_complete", blocking: false, description: "d" })) } as never };
    }
    return { ok: true, model_id: "m", usage: { tokens_in: tok, tokens_out: tok }, latency_ms: 1, data: { spec: validSpec, e2e_scenarios: [1, 2, 3].map((i) => ({ scenario_id: `e${i}`, title: "t", steps: ["s"], expected: "x" })) } as never };
  };
  return {
    loadLoopSkillPack,
    resolveScenarios,
    assemblePrompt,
    invoke,
    judge: () => ({ status: "PASS", violations: [] }),
    describeAxioms: () => ({ json_schema: { type: "object" }, core_rules: [], domain_packs: [{ pack_id: "iam_authz", rules: [] }], default_domain_packs: ["iam_authz"] }),
    readPage: () => ({ ok: false, code: "PAGE_NOT_FOUND", message: "missing", violations: [] }),
    saveCandidate: (input) => ({
      ok: true,
      candidate: {
        candidate_id: "cand_001",
        page_id: input.page_id,
        base_version: input.base_version,
        spec: validSpec as never,
        diff: { page_id: input.page_id, entries: [], added_ids: [], changed_ids: [], removed_ids: [] },
        domain_packs: input.domain_packs,
        e2e_scenarios: input.e2e_scenarios,
        audit: input.audit,
      },
    }),
    diffSpecs: (call) => ({ page_id: call.page_id, entries: [], added_ids: [], changed_ids: [], removed_ids: [] }),
  };
}

test("sync mode converges, persists state.json and round snapshot", async () => {
  const dir = mkdtempSync(join(tmpdir(), "fsm-sync-"));
  try {
    const store = createRunStore();
    const disp = createRunDispatcher(makeFakeDeps({}), store, writeRoundSnapshot);
    const res = await disp.startRun({
      request: { page_id: "page_a", user_story: "story", max_rounds: 2, reference_artifacts: [] },
      paths: { store_dir: join(dir, "specs"), trace_path: join(dir, "trace.jsonl") },
      runs_dir: join(dir, "runs"),
      preview_dir: join(dir, "preview"),
      mode: "sync",
    });
    expect(res.ok).toBe(true);
    if (!res.ok) return;
    expect(res.run.status).toBe("AWAITING_HUMAN_SIGNOFF");
    expect(res.run.last_completed_round).toBe(1);
    expect(existsSync(join(dir, "preview", "page_a", "round_1.json"))).toBe(true);
    expect(existsSync(join(dir, "preview", "page_a", "manifest.json"))).toBe(true);
  } finally {
    rmSync(dir, { recursive: true, force: true });
  }
});

test("Safeguard 1: async mode rejects concurrent active resume with ERR_RUN_ALREADY_ACTIVE", async () => {
  const dir = mkdtempSync(join(tmpdir(), "fsm-lock-"));
  try {
    const store = createRunStore();
    const disp = createRunDispatcher(makeFakeDeps({ delayMs: 80 }), store, writeRoundSnapshot);
    const started = await disp.startRun({
      request: { page_id: "page_a", user_story: "story", max_rounds: 1, reference_artifacts: [] },
      paths: { store_dir: join(dir, "specs"), trace_path: join(dir, "trace.jsonl") },
      runs_dir: join(dir, "runs"),
      preview_dir: join(dir, "preview"),
      mode: "async",
    });
    expect(started.ok).toBe(true);
    if (!started.ok) return;
    expect(started.run.status).toBe("RUNNING");

    const dup = await disp.resumeRun({
      runs_dir: join(dir, "runs"),
      preview_dir: join(dir, "preview"),
      paths: { store_dir: join(dir, "specs"), trace_path: join(dir, "trace.jsonl") },
      run_id: started.run.run_id,
      mode: "sync",
    });
    expect(dup.ok).toBe(false);
    if (!dup.ok) expect(dup.error.code).toBe("ERR_RUN_ALREADY_ACTIVE");

    // Wait for background run to finish cleanly before temp dir cleanup.
    await new Promise((r) => setTimeout(r, 350));
    const status = disp.getRun({ runs_dir: join(dir, "runs"), run_id: started.run.run_id });
    expect(status.ok).toBe(true);
    if (status.ok) expect(status.run.status).toBe("AWAITING_HUMAN_SIGNOFF");
  } finally {
    rmSync(dir, { recursive: true, force: true });
  }
});

test("Safeguard 1: crash-zombie RUNNING record (not in activeRuns) allows takeover and resumes from last_completed_round + 1", async () => {
  const dir = mkdtempSync(join(tmpdir(), "fsm-zombie-"));
  try {
    const store = createRunStore();
    const runsDir = join(dir, "runs");
    const runId = "run_zombie_01";
    store.write(runsDir, {
      run_id: runId,
      page_id: "page_a",
      mode: "sync",
      status: "RUNNING",
      stage: "AUDIT",
      owner_pid: 999999,
      created_at: "2026-12-30T00:00:00.000Z",
      updated_at: "2026-12-30T00:00:00.000Z",
      last_completed_round: 1,
      max_rounds: 3,
      resume_count: 0,
      tokens_used: 300,
      max_tokens_budget: 10000,
      request: { page_id: "page_a", user_story: "story", max_rounds: 3, reference_artifacts: [] },
      checkpoint: {
        round: 1,
        spec: { spatial: { page_id: "page_a" } },
        audit: { round: 1, calls: [], gaps: [], violations: [], converged: false },
        violations: [],
        gaps: [],
        feedback: null,
      },
      final_result: null,
      last_error: null,
    });

    const disp = createRunDispatcher(makeFakeDeps({}), store, writeRoundSnapshot);
    const resumed = await disp.resumeRun({
      runs_dir: runsDir,
      preview_dir: join(dir, "preview"),
      paths: { store_dir: join(dir, "specs"), trace_path: join(dir, "trace.jsonl") },
      run_id: runId,
      mode: "sync",
    });
    expect(resumed.ok).toBe(true);
    if (!resumed.ok) return;
    expect(resumed.run.owner_pid).toBe(process.pid);
    expect(resumed.run.resume_count).toBe(1);
    expect(resumed.run.last_completed_round).toBe(2);
    expect(resumed.run.tokens_used).toBeGreaterThan(300);
    expect(resumed.run.status).toBe("AWAITING_HUMAN_SIGNOFF");
  } finally {
    rmSync(dir, { recursive: true, force: true });
  }
});

test("Safeguard 2: enforces MAX_RESUMES cap and cumulative token budget before any LLM invoke", async () => {
  const dir = mkdtempSync(join(tmpdir(), "fsm-caps-"));
  try {
    const store = createRunStore();
    const runsDir = join(dir, "runs");
    let llmCalls = 0;
    const disp = createRunDispatcher(makeFakeDeps({ onInvoke: () => { llmCalls += 1; } }), store, writeRoundSnapshot);

    store.write(runsDir, {
      run_id: "run_max_resumes",
      page_id: "page_a",
      mode: "sync",
      status: "FAILED",
      stage: "FINALIZE",
      owner_pid: process.pid,
      created_at: "2026-12-30T00:00:00.000Z",
      updated_at: "2026-12-30T00:00:00.000Z",
      last_completed_round: 1,
      max_rounds: 3,
      resume_count: 3,
      tokens_used: 100,
      max_tokens_budget: 10000,
      request: { page_id: "page_a", user_story: "story", max_rounds: 3, reference_artifacts: [] },
      checkpoint: null,
      final_result: null,
      last_error: null,
    });
    const r1 = await disp.resumeRun({
      runs_dir: runsDir,
      preview_dir: join(dir, "preview"),
      paths: { store_dir: join(dir, "specs"), trace_path: join(dir, "trace.jsonl") },
      run_id: "run_max_resumes",
    });
    expect(r1.ok).toBe(false);
    if (!r1.ok) expect(r1.error.code).toBe("ERR_RESUME_LIMIT_EXCEEDED");
    expect(llmCalls).toBe(0);

    store.write(runsDir, {
      run_id: "run_budget_out",
      page_id: "page_a",
      mode: "sync",
      status: "FAILED",
      stage: "FINALIZE",
      owner_pid: process.pid,
      created_at: "2026-12-30T00:00:00.000Z",
      updated_at: "2026-12-30T00:00:00.000Z",
      last_completed_round: 1,
      max_rounds: 3,
      resume_count: 1,
      tokens_used: 5000,
      max_tokens_budget: 5000,
      request: { page_id: "page_a", user_story: "story", max_rounds: 3, reference_artifacts: [] },
      checkpoint: null,
      final_result: null,
      last_error: null,
    });
    const r2 = await disp.resumeRun({
      runs_dir: runsDir,
      preview_dir: join(dir, "preview"),
      paths: { store_dir: join(dir, "specs"), trace_path: join(dir, "trace.jsonl") },
      run_id: "run_budget_out",
    });
    expect(r2.ok).toBe(false);
    if (!r2.ok) expect(r2.error.code).toBe("ERR_BUDGET_EXHAUSTED");
    expect(llmCalls).toBe(0);
  } finally {
    rmSync(dir, { recursive: true, force: true });
  }
});

const pathsOf = (dir: string) => ({ store_dir: join(dir, "specs"), trace_path: join(dir, "trace.jsonl") });

test("Lock L2: same-page, cap, proposeStory slot, release, and external resume", async () => {
  const dir = mkdtempSync(join(tmpdir(), "fsm-l2-"));
  try {
    const store = createRunStore();
    const slow = createRunDispatcher(makeFakeDeps({ delayMs: 60 }), store, writeRoundSnapshot);
    const same = await Promise.all(Array.from({ length: 16 }, () => slow.startRun({
      request: { page_id: "page_a", user_story: "story", max_rounds: 1, reference_artifacts: [] },
      paths: pathsOf(dir),
      runs_dir: join(dir, "runs"),
      preview_dir: join(dir, "preview"),
      mode: "async",
    })));
    expect(same.filter((r) => r.ok)).toHaveLength(1);
    expect(same.filter((r) => !r.ok && r.error.code === "ERR_RUN_ALREADY_ACTIVE")).toHaveLength(15);
    await new Promise((r) => setTimeout(r, 400));

    const capDir = mkdtempSync(join(tmpdir(), "fsm-cap-"));
    const cap = createRunDispatcher(makeFakeDeps({ delayMs: 80 }), createRunStore(), writeRoundSnapshot);
    const many = await Promise.all(Array.from({ length: 16 }, (_, i) => cap.startRun({
      request: { page_id: `page_${i}`, user_story: "story", max_rounds: 1, reference_artifacts: [] },
      paths: pathsOf(capDir),
      runs_dir: join(capDir, "runs"),
      preview_dir: join(capDir, "preview"),
      mode: "async",
    })));
    expect(many.filter((r) => r.ok)).toHaveLength(4);
    expect(many.filter((r) => !r.ok && r.error.code === "ERR_CONCURRENCY_LIMIT")).toHaveLength(12);
    await new Promise((r) => setTimeout(r, 500));
    const freed = await cap.startRun({
      request: { page_id: "page_free", user_story: "story", max_rounds: 1, reference_artifacts: [] },
      paths: pathsOf(capDir),
      runs_dir: join(capDir, "runs"),
      preview_dir: join(capDir, "preview"),
      mode: "sync",
    });
    expect(freed.ok).toBe(true);
    rmSync(capDir, { recursive: true, force: true });

    let invokes = 0;
    const hold = createRunDispatcher(makeFakeDeps({ delayMs: 80, onInvoke: () => { invokes += 1; } }), createRunStore(), writeRoundSnapshot);
    const legacy = hold.proposeStory({ request: { page_id: "page_legacy", user_story: "story", max_rounds: 1, reference_artifacts: [] }, paths: pathsOf(dir) });
    await new Promise((r) => setTimeout(r, 10));
    const blocked = await hold.startRun({
      request: { page_id: "page_legacy", user_story: "story", max_rounds: 1, reference_artifacts: [] },
      paths: pathsOf(dir),
      runs_dir: join(dir, "runs2"),
      preview_dir: join(dir, "preview2"),
      mode: "async",
    });
    expect(blocked.ok).toBe(false);
    if (!blocked.ok) expect(blocked.error.code).toBe("ERR_RUN_ALREADY_ACTIVE");
    await legacy;

    const asyncDisp = createRunDispatcher(makeFakeDeps({ delayMs: 70 }), createRunStore(), writeRoundSnapshot);
    const started = await asyncDisp.startRun({
      request: { page_id: "page_hold", user_story: "story", max_rounds: 1, reference_artifacts: [] },
      paths: pathsOf(dir),
      runs_dir: join(dir, "runs3"),
      preview_dir: join(dir, "preview3"),
      mode: "async",
    });
    expect(started.ok).toBe(true);
    const stillHeld = await asyncDisp.startRun({
      request: { page_id: "page_hold", user_story: "story", max_rounds: 1, reference_artifacts: [] },
      paths: pathsOf(dir),
      runs_dir: join(dir, "runs3"),
      preview_dir: join(dir, "preview3"),
      mode: "async",
    });
    expect(stillHeld.ok).toBe(false);
    await new Promise((r) => setTimeout(r, 400));
    const after = await asyncDisp.startRun({
      request: { page_id: "page_hold", user_story: "story", max_rounds: 1, reference_artifacts: [] },
      paths: pathsOf(dir),
      runs_dir: join(dir, "runs3"),
      preview_dir: join(dir, "preview3"),
      mode: "sync",
    });
    expect(after.ok).toBe(true);

    const failing = createRunDispatcher(makeFakeDeps({ failRound: 1 }), createRunStore(), writeRoundSnapshot);
    const failed = await failing.startRun({
      request: { page_id: "page_fail", user_story: "story", max_rounds: 1, reference_artifacts: [] },
      paths: pathsOf(dir),
      runs_dir: join(dir, "runs4"),
      preview_dir: join(dir, "preview4"),
      mode: "sync",
    });
    expect(failed.ok).toBe(true);
    const retryFail = await failing.startRun({
      request: { page_id: "page_fail", user_story: "story", max_rounds: 1, reference_artifacts: [] },
      paths: pathsOf(dir),
      runs_dir: join(dir, "runs4"),
      preview_dir: join(dir, "preview4"),
      mode: "sync",
    });
    expect(retryFail.ok).toBe(true);

    const boom = {
      mintId: () => "run_boom",
      read: () => null,
      write: () => { throw Object.assign(new Error("write failed"), { code: "RUN_STORE_ERROR" }); },
    };
    const broken = createRunDispatcher(makeFakeDeps({}), boom, writeRoundSnapshot);
    const writeFail = await broken.startRun({
      request: { page_id: "page_write", user_story: "story", max_rounds: 1, reference_artifacts: [] },
      paths: pathsOf(dir),
      runs_dir: join(dir, "runs5"),
      preview_dir: join(dir, "preview5"),
      mode: "sync",
    });
    expect(writeFail.ok).toBe(false);
    const writeAgain = await broken.startRun({
      request: { page_id: "page_write", user_story: "story", max_rounds: 1, reference_artifacts: [] },
      paths: pathsOf(dir),
      runs_dir: join(dir, "runs5"),
      preview_dir: join(dir, "preview5"),
      mode: "sync",
    });
    expect(writeAgain.ok).toBe(false);

    const extStore = createRunStore();
    const ext = createRunDispatcher(makeFakeDeps({ onInvoke: () => { invokes += 1; } }), extStore, writeRoundSnapshot);
    const recorded = ext.recordExternalRound({
      request: {
        run_id: null,
        page_id: "page_ext",
        round_index: 1,
        candidate_spec: { spatial: { page_id: "page_ext" } },
        critic_gaps: [],
        domain_packs: [],
        e2e_scenarios: [],
      },
      paths: pathsOf(dir),
      runs_dir: join(dir, "runs6"),
      preview_dir: join(dir, "preview6"),
    });
    expect(recorded.ok).toBe(true);
    if (!recorded.ok) return;
    const before = invokes;
    const resumed = await ext.resumeRun({
      runs_dir: join(dir, "runs6"),
      preview_dir: join(dir, "preview6"),
      paths: pathsOf(dir),
      run_id: recorded.run_id,
      mode: "sync",
    });
    expect(resumed.ok).toBe(false);
    if (!resumed.ok) expect(resumed.error.code).toBe("ERR_RUN_DRIVER_MISMATCH");
    expect(invokes).toBe(before);
  } finally {
    rmSync(dir, { recursive: true, force: true });
  }
});
