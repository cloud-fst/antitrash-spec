import type { JsonValue } from "../../p_ssot/ssot_axiom_schema/ssot_axiom_schema";
import type { Failure, FlowGap, ProposeCall, ProposeResult, ProposeStoryRequest, RoundAudit } from "../../p_ssot/ssot_mcp_contract/ssot_mcp_contract";
import type { Violation } from "../../p_ssot/ssot_rule_catalog/ssot_rule_catalog";
import {
  DEFAULT_MAX_TOKENS_BUDGET,
  MAX_CONCURRENT_RUNS,
  MAX_RESUMES,
  PLAYGROUND_MAX_ROUNDS,
  type DriverSource,
  type GetRunCall,
  type RecordRoundCall,
  type RecordRoundResult,
  type ResumeRunCall,
  type RunMode,
  type RunStateRecord,
  type RunStatusResult,
  type StartRunCall,
  type StartRunResult,
} from "../../p_ssot/ssot_run_state/ssot_run_state";
import type { DispatcherDeps } from "../orch_pipeline_port/orch_pipeline_port";
import { extractHotspotZones, runPipeline } from "../orch_pipeline_run/orch_pipeline_run";
import type { PipelineResumeState, RoundCompleteEvent, RunDispatcher, RunStore, WriteRoundSnapshot } from "../orch_run_port/orch_run_port";

const fail = (code: string, message: string, violations: readonly Violation[] = []): Failure => ({
  ok: false,
  code,
  message,
  violations,
});

const asFailure = (err: unknown, fallback: string): Failure => {
  const message = err instanceof Error ? err.message : String(err);
  const code = (err as { readonly code?: string } | null)?.code ?? fallback;
  return fail(code, message);
};

const driverOf = (mode: RunMode): DriverSource => (mode === "async" ? "api_mock_async" : "api_mock_sync");

function isPidAlive(pid: number): boolean {
  if (!Number.isInteger(pid) || pid <= 0) return false;
  try {
    process.kill(pid, 0);
    return true;
  } catch (err) {
    return (err as NodeJS.ErrnoException).code === "EPERM";
  }
}

function specPageId(spec: JsonValue): string | undefined {
  if (spec === null || typeof spec !== "object" || Array.isArray(spec) || !Object.hasOwn(spec, "spatial")) return undefined;
  const spatial = (spec as { readonly spatial: JsonValue }).spatial;
  if (spatial === null || typeof spatial !== "object" || Array.isArray(spatial) || !Object.hasOwn(spatial, "page_id")) return undefined;
  const pageId = (spatial as { readonly page_id: JsonValue }).page_id;
  return typeof pageId === "string" ? pageId : undefined;
}

function committedOf(deps: DispatcherDeps, storeDir: string, pageId: string): { readonly spec: JsonValue | null; readonly version: number; readonly error: Failure | null } {
  const page = deps.readPage({ store_dir: storeDir, page_id: pageId });
  if (page.ok) return { spec: page.stored.spec as unknown as JsonValue, version: page.stored.version, error: null };
  if (page.code === "PAGE_NOT_FOUND") return { spec: null, version: 0, error: null };
  return { spec: null, version: 0, error: page };
}

export function createRunDispatcher(
  deps: DispatcherDeps,
  store: RunStore,
  writeSnapshot: WriteRoundSnapshot,
): RunDispatcher {
  const activeRuns = new Map<string, string>();
  const activePages = new Set<string>();

  function claim(runId: string | null, pageId: string): (() => void) | Failure {
    if ((runId !== null && activeRuns.has(runId)) || activePages.has(pageId)) {
      return fail("ERR_RUN_ALREADY_ACTIVE", `Page ${pageId} already has an active run.`);
    }
    if (activePages.size >= MAX_CONCURRENT_RUNS) {
      return fail("ERR_CONCURRENCY_LIMIT", `At most ${MAX_CONCURRENT_RUNS} pages may run at once.`);
    }
    if (runId !== null) activeRuns.set(runId, pageId);
    activePages.add(pageId);
    let released = false;
    return () => {
      if (released) return;
      released = true;
      if (runId !== null) activeRuns.delete(runId);
      activePages.delete(pageId);
    };
  }

  async function executeLocked(
    runsDir: string,
    previewDir: string,
    paths: StartRunCall["paths"],
    initial: RunStateRecord,
    release: () => void,
    resume?: PipelineResumeState,
  ): Promise<{ readonly record: RunStateRecord; readonly result: ProposeResult }> {
    let current = initial;
    const driver = initial.driver_source ?? driverOf(initial.mode);
    try {
      const committed = committedOf(deps, paths.store_dir, current.page_id);
      if (committed.error) throw Object.assign(new Error(committed.error.message), { code: committed.error.code });
      const result = await runPipeline(
        { request: current.request, paths },
        deps,
        {
          resume,
          max_tokens_budget: current.max_tokens_budget,
          onRoundComplete: (ev: RoundCompleteEvent) => {
            const ts = new Date().toISOString();
            const before = current.checkpoint?.spec ?? committed.spec;
            writeSnapshot(previewDir, {
              run_id: current.run_id,
              page_id: current.page_id,
              round: ev.round,
              timestamp: ts,
              spec: ev.spec,
              violations: ev.violations,
              gaps: ev.gaps,
              audit: ev.audit,
              driver_source: driver,
              round_diff: deps.diffSpecs({ page_id: current.page_id, before, after: ev.spec }),
            });
            current = {
              ...current,
              stage: "AUDIT",
              owner_pid: process.pid,
              updated_at: ts,
              last_completed_round: ev.round,
              tokens_used: ev.tokens_used,
              checkpoint: {
                round: ev.round,
                spec: ev.spec,
                audit: ev.audit,
                violations: ev.violations,
                gaps: ev.gaps,
                feedback: ev.feedback,
              },
            };
            store.write(runsDir, current);
          },
        },
      );

      const doneTs = new Date().toISOString();
      if (result.ok) {
        current = {
          ...current,
          status: "AWAITING_HUMAN_SIGNOFF",
          stage: "FINALIZE",
          owner_pid: process.pid,
          updated_at: doneTs,
          final_result: result,
          last_error: null,
        };
      } else {
        current = {
          ...current,
          status: "FAILED",
          stage: "FINALIZE",
          owner_pid: process.pid,
          updated_at: doneTs,
          final_result: result,
          last_error: fail(result.code, result.message),
        };
      }
      store.write(runsDir, current);
      return { record: current, result };
    } catch (err) {
      const error = asFailure(err, "RUN_EXECUTION_ERROR");
      const failed: RunStateRecord = {
        ...current,
        status: "FAILED",
        stage: "FINALIZE",
        owner_pid: process.pid,
        updated_at: new Date().toISOString(),
        last_error: error,
      };
      try {
        store.write(runsDir, failed);
      } catch {
        // Best-effort failure persistence.
      }
      return {
        record: failed,
        result: {
          ok: false,
          status: "ABORTED",
          code: error.code,
          message: error.message,
          last_candidate: current.checkpoint?.spec ?? null,
          audit: current.checkpoint ? [current.checkpoint.audit] : [],
        },
      };
    } finally {
      release();
    }
  }

  function recordExternalRound(call: RecordRoundCall): RecordRoundResult {
    const req = call.request;
    const held = claim(req.run_id, req.page_id);
    if ("ok" in held) return held;
    try {
      if (!Number.isInteger(req.round_index) || req.round_index < 1 || req.round_index > PLAYGROUND_MAX_ROUNDS) {
        return fail("INVALID_ROUND", `round_index must be an integer in [1, ${PLAYGROUND_MAX_ROUNDS}].`);
      }
      let existing: RunStateRecord | null = null;
      if (req.run_id !== null) {
        existing = store.read(call.runs_dir, req.run_id);
        if (!existing) return fail("RUN_NOT_FOUND", `No persisted run found for ${req.run_id}.`);
        if (existing.page_id !== req.page_id) return fail("PAGE_MISMATCH", `Run ${req.run_id} belongs to ${existing.page_id}.`);
        if (existing.driver_source !== "cursor_external") {
          return fail("ERR_RUN_DRIVER_MISMATCH", `Run ${req.run_id} is not a cursor_external run.`);
        }
        if (existing.status === "AWAITING_HUMAN_SIGNOFF" || existing.status === "COMPLETED") {
          return fail("ERR_RUN_TERMINAL", `Run ${req.run_id} is already in terminal status ${existing.status}.`);
        }
        if (req.round_index !== existing.last_completed_round + 1) {
          return fail("ERR_ROUND_OUT_OF_ORDER", `Expected round ${existing.last_completed_round + 1}.`);
        }
      } else if (req.round_index !== 1) {
        return fail("ERR_ROUND_OUT_OF_ORDER", "A new external run must start at round 1.");
      }

      const committed = committedOf(deps, call.paths.store_dir, req.page_id);
      if (committed.error) return committed.error;
      const runId = existing?.run_id ?? store.mintId();
      const baseVersion = existing?.base_version ?? committed.version;
      const before = req.round_index === 1 ? (existing?.checkpoint?.spec ?? committed.spec) : (existing?.checkpoint?.spec ?? committed.spec);

      const verdict = deps.judge({ spec: req.candidate_spec, domain_packs: req.domain_packs });
      const violations: Violation[] = [...verdict.violations];
      if (verdict.status === "PASS" && specPageId(req.candidate_spec) !== req.page_id) {
        violations.push({ rule_id: "PAGE_MISMATCH", json_path: "$.spatial.page_id", message: `Expected page_id ${req.page_id}.` });
      }
      const round_diff = deps.diffSpecs({ page_id: req.page_id, before, after: req.candidate_spec });
      const next_hotspot_zones = extractHotspotZones(violations, req.critic_gaps);
      const blockingGaps = req.critic_gaps.filter((g: FlowGap) => g.blocking);
      const status: "PASS" | "RETRY" = violations.length === 0 && blockingGaps.length === 0 ? "PASS" : "RETRY";

      let candidate_id: string | null = null;
      if (status === "PASS") {
        const saved = deps.saveCandidate({
          store_dir: call.paths.store_dir,
          page_id: req.page_id,
          base_version: baseVersion,
          spec: req.candidate_spec,
          domain_packs: req.domain_packs,
          e2e_scenarios: req.e2e_scenarios,
          audit: [],
        });
        if (!saved.ok) return saved;
        candidate_id = saved.candidate.candidate_id;
      }

      const ts = new Date().toISOString();
      const audit: RoundAudit = { round: req.round_index, calls: [], gaps: req.critic_gaps, violations, converged: status === "PASS" };
      writeSnapshot(call.preview_dir, {
        run_id: runId,
        page_id: req.page_id,
        round: req.round_index,
        timestamp: ts,
        spec: req.candidate_spec,
        violations,
        gaps: req.critic_gaps,
        audit,
        driver_source: "cursor_external",
        round_diff,
      });

      const request: ProposeStoryRequest = existing?.request ?? {
        page_id: req.page_id,
        user_story: "",
        max_rounds: PLAYGROUND_MAX_ROUNDS,
        reference_artifacts: [],
        domain_packs: req.domain_packs,
      };
      const record: RunStateRecord = {
        run_id: runId,
        page_id: req.page_id,
        mode: existing?.mode ?? "sync",
        status: status === "PASS" ? "AWAITING_HUMAN_SIGNOFF" : "PAUSED",
        stage: status === "PASS" ? "FINALIZE" : "AUDIT",
        owner_pid: process.pid,
        created_at: existing?.created_at ?? ts,
        updated_at: ts,
        last_completed_round: req.round_index,
        max_rounds: PLAYGROUND_MAX_ROUNDS,
        resume_count: existing?.resume_count ?? 0,
        tokens_used: existing?.tokens_used ?? 0,
        max_tokens_budget: existing?.max_tokens_budget ?? DEFAULT_MAX_TOKENS_BUDGET,
        request,
        checkpoint: {
          round: req.round_index,
          spec: req.candidate_spec,
          audit,
          violations,
          gaps: req.critic_gaps,
          feedback: { violations, blocking_gaps: blockingGaps, previous_spec: req.candidate_spec },
        },
        final_result: null,
        last_error: null,
        driver_source: "cursor_external",
        base_version: baseVersion,
      };
      store.write(call.runs_dir, record);
      return {
        ok: true,
        run_id: runId,
        page_id: req.page_id,
        round_index: req.round_index,
        status,
        violations,
        round_diff,
        next_hotspot_zones,
        candidate_id,
      };
    } catch (err) {
      return asFailure(err, "RUN_STORE_ERROR");
    } finally {
      held();
    }
  }

  return {
    async startRun(call: StartRunCall): Promise<StartRunResult> {
      const maxTokensBudget =
        call.max_tokens_budget ??
        call.request.max_tokens_budget ??
        DEFAULT_MAX_TOKENS_BUDGET;
      if (!Number.isFinite(maxTokensBudget) || maxTokensBudget <= 0) {
        return { ok: false, error: fail("INVALID_TOKEN_BUDGET", "max_tokens_budget must be a positive number.") };
      }
      const runId = store.mintId();
      const held = claim(runId, call.request.page_id);
      if ("ok" in held) return { ok: false, error: held };

      const now = new Date().toISOString();
      const initial: RunStateRecord = {
        run_id: runId,
        page_id: call.request.page_id,
        mode: call.mode,
        status: "RUNNING",
        stage: "INIT",
        owner_pid: process.pid,
        created_at: now,
        updated_at: now,
        last_completed_round: 0,
        max_rounds: call.request.max_rounds ?? 3,
        resume_count: 0,
        tokens_used: 0,
        max_tokens_budget: maxTokensBudget,
        request: call.request,
        checkpoint: null,
        final_result: null,
        last_error: null,
        driver_source: driverOf(call.mode),
      };

      try {
        store.write(call.runs_dir, initial);
      } catch (err) {
        held();
        return { ok: false, error: asFailure(err, "RUN_STORE_ERROR") };
      }

      if (call.mode === "async") {
        void executeLocked(call.runs_dir, call.preview_dir, call.paths, initial, held);
        return { ok: true, run: initial, result: null };
      }

      const { record, result } = await executeLocked(call.runs_dir, call.preview_dir, call.paths, initial, held);
      return { ok: true, run: record, result };
    },

    getRun(call: GetRunCall): RunStatusResult {
      try {
        const record = store.read(call.runs_dir, call.run_id);
        if (!record) {
          return { ok: false, error: fail("RUN_NOT_FOUND", `No persisted run found for ${call.run_id}.`) };
        }
        return { ok: true, run: record };
      } catch (err) {
        return { ok: false, error: asFailure(err, "RUN_STORE_ERROR") };
      }
    },

    async resumeRun(call: ResumeRunCall): Promise<RunStatusResult> {
      if (activeRuns.has(call.run_id)) {
        return {
          ok: false,
          error: fail("ERR_RUN_ALREADY_ACTIVE", `Run ${call.run_id} is already actively executing in this process.`),
        };
      }

      let existing: RunStateRecord | null;
      try {
        existing = store.read(call.runs_dir, call.run_id);
      } catch (err) {
        return { ok: false, error: asFailure(err, "RUN_STORE_ERROR") };
      }

      if (!existing) {
        return { ok: false, error: fail("RUN_NOT_FOUND", `No persisted run found for ${call.run_id}.`) };
      }
      if (existing.driver_source === "cursor_external") {
        return { ok: false, error: fail("ERR_RUN_DRIVER_MISMATCH", `Run ${call.run_id} is driven by cursor_external and cannot be resumed.`) };
      }
      if (existing.status === "COMPLETED" || existing.status === "AWAITING_HUMAN_SIGNOFF") {
        return {
          ok: false,
          error: fail("ERR_RUN_TERMINAL", `Run ${call.run_id} is already in terminal status ${existing.status}.`),
        };
      }
      if (existing.status === "RUNNING" && existing.owner_pid !== process.pid && isPidAlive(existing.owner_pid)) {
        return {
          ok: false,
          error: fail("ERR_RUN_ALREADY_ACTIVE", `Run ${call.run_id} is owned by live process ${existing.owner_pid}.`),
        };
      }
      if (existing.resume_count >= MAX_RESUMES) {
        return {
          ok: false,
          error: fail(
            "ERR_RESUME_LIMIT_EXCEEDED",
            `Run ${call.run_id} reached maximum resume limit (${MAX_RESUMES}).`,
          ),
        };
      }
      if (existing.tokens_used >= existing.max_tokens_budget) {
        return {
          ok: false,
          error: fail(
            "ERR_BUDGET_EXHAUSTED",
            `Run ${call.run_id} exhausted cumulative token budget (${existing.tokens_used}/${existing.max_tokens_budget}).`,
          ),
        };
      }

      const held = claim(call.run_id, existing.page_id);
      if ("ok" in held) return { ok: false, error: held };

      const resumedMode = call.mode ?? existing.mode;
      const resumedRecord: RunStateRecord = {
        ...existing,
        mode: resumedMode,
        status: "RUNNING",
        stage: "REPAIR",
        owner_pid: process.pid,
        updated_at: new Date().toISOString(),
        resume_count: existing.resume_count + 1,
        last_error: null,
        driver_source: driverOf(resumedMode),
      };

      try {
        store.write(call.runs_dir, resumedRecord);
      } catch (err) {
        held();
        return { ok: false, error: asFailure(err, "RUN_STORE_ERROR") };
      }

      const cp = existing.checkpoint;
      const resumeState: PipelineResumeState = {
        start_round: existing.last_completed_round + 1,
        initial_tokens_used: existing.tokens_used,
        initial_audit: cp ? [cp.audit] : [],
        initial_feedback: cp ? cp.feedback : null,
        initial_violations: cp ? cp.violations : [],
        initial_gaps: cp ? cp.gaps : [],
      };

      if (resumedMode === "async") {
        void executeLocked(call.runs_dir, call.preview_dir, call.paths, resumedRecord, held, resumeState);
        return { ok: true, run: resumedRecord };
      }

      const { record } = await executeLocked(call.runs_dir, call.preview_dir, call.paths, resumedRecord, held, resumeState);
      return { ok: true, run: record };
    },

    async proposeStory(call: ProposeCall): Promise<ProposeResult> {
      const held = claim(null, call.request.page_id);
      if ("ok" in held) {
        return { ok: false, status: "ABORTED", code: held.code, message: held.message, last_candidate: null, audit: [] };
      }
      try {
        return await runPipeline(call, deps);
      } finally {
        held();
      }
    },

    recordExternalRound,
  };
}
