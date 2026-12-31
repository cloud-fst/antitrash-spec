/** Inert request and result shapes shared across planes and the MCP surface. */

import type { JsonValue, LivingSpec } from "../ssot_axiom_schema/ssot_axiom_schema";
import type { LoopRole, TokenUsage } from "../ssot_invoke_contract/ssot_invoke_contract";
import type { RuleDescriptor, Violation } from "../ssot_rule_catalog/ssot_rule_catalog";
import type { GapKind, PageTraits, Scenario } from "../ssot_scenario_query/ssot_scenario_query";

export const REFERENCE_ARTIFACT_KINDS = ["domain_blueprint", "api_contract", "blackbox_trace", "wireframe_note"] as const;
export type ReferenceArtifactKind = (typeof REFERENCE_ARTIFACT_KINDS)[number];

export type ReferenceArtifact = {
  readonly kind: ReferenceArtifactKind;
  readonly source: string;
  readonly content: string;
};

export type ProposeStoryRequest = {
  readonly page_id: string;
  readonly user_story: string;
  readonly max_rounds: number | null;
  readonly reference_artifacts: readonly ReferenceArtifact[];
  readonly domain_packs?: readonly string[];
  readonly mode?: "sync" | "async";
  readonly max_tokens_budget?: number;
};

export type RuntimePaths = {
  readonly store_dir: string;
  readonly trace_path: string;
  readonly runs_dir?: string;
  readonly preview_dir?: string;
};

export type ProposeCall = {
  readonly request: ProposeStoryRequest;
  readonly paths: RuntimePaths;
};

export type Failure = {
  readonly ok: false;
  readonly code: string;
  readonly message: string;
  readonly violations: readonly Violation[];
};

export type DiffEntry = {
  readonly op: "add" | "remove" | "change";
  readonly json_path: string;
  readonly before: JsonValue | null;
  readonly after: JsonValue | null;
};

export type SpecDiff = {
  readonly page_id: string;
  readonly entries: readonly DiffEntry[];
  readonly added_ids: readonly string[];
  readonly changed_ids: readonly string[];
  readonly removed_ids: readonly string[];
};

/** Either side may be an incomplete spec, so both stay plain JSON. */
export type DiffCall = {
  readonly page_id: string;
  readonly before: JsonValue | null;
  readonly after: JsonValue;
};

export type FlowGap = {
  readonly gap_id: string;
  readonly kind: GapKind;
  readonly rubric_id: string;
  readonly blocking: boolean;
  readonly description: string;
};

export type E2eScenario = {
  readonly scenario_id: string;
  readonly title: string;
  readonly steps: readonly string[];
  readonly expected: string;
};

export type RoundAudit = {
  readonly round: number;
  readonly calls: readonly { readonly role: LoopRole; readonly model_id: string; readonly usage: TokenUsage; readonly latency_ms: number }[];
  readonly gaps: readonly FlowGap[];
  readonly violations: readonly Violation[];
  readonly converged: boolean;
};

export type PageRef = {
  readonly store_dir: string;
  readonly page_id: string;
};

export type StoredSpec = {
  readonly page_id: string;
  readonly version: number;
  readonly origin: "committed" | "builtin_fixture";
  readonly spec: LivingSpec;
};

export type CandidateInput = {
  readonly store_dir: string;
  readonly page_id: string;
  readonly base_version: number;
  readonly spec: JsonValue;
  readonly domain_packs: readonly string[];
  readonly e2e_scenarios: readonly E2eScenario[];
  readonly audit: readonly RoundAudit[];
};

export type CandidateRecord = {
  readonly candidate_id: string;
  readonly page_id: string;
  readonly base_version: number;
  readonly spec: LivingSpec;
  readonly diff: SpecDiff;
  readonly domain_packs: readonly string[];
  readonly e2e_scenarios: readonly E2eScenario[];
  readonly audit: readonly RoundAudit[];
};

export type ProposeResult =
  | { readonly ok: true; readonly status: "CONVERGED"; readonly candidate: CandidateRecord }
  | {
      readonly ok: false;
      readonly status: "EXHAUSTED" | "ABORTED";
      readonly code: string;
      readonly message: string;
      readonly last_candidate: JsonValue | null;
      readonly audit: readonly RoundAudit[];
    };

export type ValidateCall = {
  readonly spec: JsonValue;
  readonly domain_packs: readonly string[];
};

export type AxiomCatalog = {
  readonly json_schema: JsonValue;
  readonly core_rules: readonly RuleDescriptor[];
  readonly domain_packs: readonly { readonly pack_id: string; readonly rules: readonly RuleDescriptor[] }[];
  readonly default_domain_packs: readonly string[];
};

export type RenderCall = {
  readonly store_dir: string;
  readonly page_id: string;
  readonly spec: JsonValue | null;
  readonly view: "auto" | "committed" | "candidate";
};

export type RenderResult =
  | {
      readonly ok: true;
      readonly page_id: string;
      readonly source: "inline" | "candidate" | "committed" | "builtin_fixture";
      readonly candidate_id: string | null;
      readonly html: string;
    }
  | Failure;

export type CommitCall = {
  readonly store_dir: string;
  readonly page_id: string;
  readonly candidate_id: string;
  readonly reviewer: string;
  readonly human_signoff_ref?: string;
};

export type HandoffDiff = {
  readonly page_id: string;
  readonly from_version: number;
  readonly to_version: number;
  readonly candidate_id: string;
  readonly reviewer: string;
  readonly diff: SpecDiff;
  readonly e2e_scenarios: readonly E2eScenario[];
};

export type CommitResult =
  | { readonly ok: true; readonly version: number; readonly handoff_path: string; readonly handoff: HandoffDiff }
  | Failure;

export type ReadResult = { readonly ok: true; readonly stored: StoredSpec } | Failure;
export type SaveResult = { readonly ok: true; readonly candidate: CandidateRecord } | Failure;
export type ListResult = { readonly page_ids: readonly string[] };

export type ScenarioListResult = { readonly ok: true; readonly scenarios: readonly Scenario[] } | Failure;

export type ResolvePageScenariosCall = {
  readonly store_dir: string;
  readonly page_id: string;
  readonly base_spec: JsonValue | null;
  readonly draft_summary: JsonValue | null;
  readonly round_index: number;
  readonly hotspot_zones: readonly string[];
  readonly max_scenarios: number;
};

export type ResolvePageScenariosResult =
  | {
      readonly ok: true;
      readonly page_id: string;
      readonly round_index: number;
      readonly page_traits: PageTraits;
      readonly scenarios: readonly Scenario[];
    }
  | Failure;

export type EntryContext = {
  readonly paths: RuntimePaths;
  readonly preview_dir: string;
  readonly preview_port: number;
  readonly preview_origin: string;
  readonly runs_dir?: string;
  readonly design_dir?: string;
  readonly handoff_dir?: string;
};
