/** Composition root of @P_orchestrator. Binds ports to connectors and built-in sources. */

import { forwardDiffSpecs, forwardGetAxiomCatalog, forwardGetPage, forwardSaveCandidate, forwardValidateSpec } from "../../connectors/p_conn_orchestrator_spec_core/orch_core_forward/orch_core_forward";
import { forwardInvokeStructured } from "../../connectors/p_conn_orchestrator_llm_gateway/orch_gateway_forward/orch_gateway_forward";
import type { ProposeCall, ProposeResult, ResolvePageScenariosCall, ResolvePageScenariosResult, ScenarioListResult } from "../../p_ssot/ssot_mcp_contract/ssot_mcp_contract";
import { DEFAULT_MAX_SCENARIOS, HARD_MAX_SCENARIOS, type ScenarioQuery } from "../../p_ssot/ssot_scenario_query/ssot_scenario_query";
import type { GetRunCall, RecordRoundCall, RecordRoundResult, ResumeRunCall, RunStatusResult, StartRunCall, StartRunResult } from "../../p_ssot/ssot_run_state/ssot_run_state";
import type { DispatcherDeps } from "../orch_pipeline_port/orch_pipeline_port";
import { extractPageTraits } from "../orch_pipeline_run/orch_pipeline_run";
import { assemblePrompt } from "../orch_prompt_assemble/orch_prompt_assemble";
import { createRunDispatcher } from "../orch_run_dispatch/orch_run_dispatch";
import type { RunDispatcher } from "../orch_run_port/orch_run_port";
import { createRunStore } from "../orch_run_store/orch_run_store";
import { resolveScenarios, ScenarioError } from "../orch_scenario_load/orch_scenario_load";
import { loadLoopSkillPack } from "../orch_skill_load/orch_skill_load";
import { writeRoundSnapshot } from "../orch_snapshot_write/orch_snapshot_write";

const DEPS: DispatcherDeps = Object.freeze({
  loadLoopSkillPack,
  resolveScenarios,
  assemblePrompt,
  invoke: forwardInvokeStructured,
  judge: forwardValidateSpec,
  describeAxioms: forwardGetAxiomCatalog,
  readPage: forwardGetPage,
  saveCandidate: forwardSaveCandidate,
  diffSpecs: forwardDiffSpecs,
});

const RUN_STORE = createRunStore();
const RUN_DISPATCHER: RunDispatcher = createRunDispatcher(DEPS, RUN_STORE, writeRoundSnapshot);

export function proposeStory(call: ProposeCall): Promise<ProposeResult> {
  return RUN_DISPATCHER.proposeStory(call);
}

export function startRun(call: StartRunCall): Promise<StartRunResult> {
  return RUN_DISPATCHER.startRun(call);
}

export function getRun(call: GetRunCall): RunStatusResult {
  return RUN_DISPATCHER.getRun(call);
}

export function resumeRun(call: ResumeRunCall): Promise<RunStatusResult> {
  return RUN_DISPATCHER.resumeRun(call);
}

export function recordExternalRound(call: RecordRoundCall): RecordRoundResult {
  return RUN_DISPATCHER.recordExternalRound(call);
}

export function listScenarios(query: ScenarioQuery): ScenarioListResult {
  try {
    return { ok: true, scenarios: resolveScenarios(query) };
  } catch (err) {
    if (err instanceof ScenarioError) return { ok: false, code: "INVALID_SCENARIO_QUERY", message: err.message, violations: [] };
    throw err;
  }
}

function asLiving(spec: ResolvePageScenariosCall["base_spec"]): Parameters<typeof extractPageTraits>[0] {
  if (spec === null) return null;
  const verdict = DEPS.judge({ spec, domain_packs: DEPS.describeAxioms().default_domain_packs });
  if (verdict.violations.some((v) => v.rule_id === "SCHEMA_INVALID")) return null;
  return spec as Parameters<typeof extractPageTraits>[0];
}

export function resolvePageScenarios(call: ResolvePageScenariosCall): ResolvePageScenariosResult {
  try {
    let base = call.base_spec;
    if (base === null) {
      const page = DEPS.readPage({ store_dir: call.store_dir, page_id: call.page_id });
      if (page.ok) base = page.stored.spec as unknown as ResolvePageScenariosCall["base_spec"];
      else if (page.code !== "PAGE_NOT_FOUND") return page;
    }
    const living = asLiving(base);
    const draft = (living === null && base !== null ? { draft: call.draft_summary, base_spec: base } : (call.draft_summary ?? {})) as Parameters<typeof extractPageTraits>[1];
    const page_traits = extractPageTraits(living, draft);
    const cap = Number.isInteger(call.max_scenarios) ? Math.min(HARD_MAX_SCENARIOS, Math.max(1, call.max_scenarios)) : DEFAULT_MAX_SCENARIOS;
    const scenarios = resolveScenarios({
      category: "all",
      page_traits,
      round_index: call.round_index,
      hotspot_zones: call.hotspot_zones,
      max_scenarios: cap,
    }).slice(0, cap);
    return { ok: true, page_id: call.page_id, round_index: call.round_index, page_traits, scenarios };
  } catch (err) {
    if (err instanceof ScenarioError) return { ok: false, code: "INVALID_SCENARIO_QUERY", message: err.message, violations: [] };
    throw err;
  }
}
