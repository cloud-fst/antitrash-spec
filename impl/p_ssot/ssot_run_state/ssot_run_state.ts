import type { JsonValue } from "../ssot_axiom_schema/ssot_axiom_schema";
import type { Violation } from "../ssot_rule_catalog/ssot_rule_catalog";
import type {
  E2eScenario,
  Failure,
  FlowGap,
  ProposeResult,
  ProposeStoryRequest,
  ReferenceArtifact,
  RoundAudit,
  RuntimePaths,
  SpecDiff,
} from "../ssot_mcp_contract/ssot_mcp_contract";

export const MAX_RESUMES = 3 as const;
export const DEFAULT_MAX_TOKENS_BUDGET = 250000 as const;
/** Pages one dispatcher may hold at a time, over every entry point. */
export const MAX_CONCURRENT_RUNS = 4 as const;
export const PLAYGROUND_MAX_ROUNDS = 5 as const;
/** Pattern source, not a RegExp, because a RegExp carries mutable state. */
export const SAFE_ID_PATTERN = "^[a-z0-9][a-z0-9_-]{0,63}$" as const;

export const DRIVER_SOURCES = ["api_mock_sync", "api_mock_async", "cursor_external"] as const;
export type DriverSource = (typeof DRIVER_SOURCES)[number];

export const RUN_MODES = ["sync", "async"] as const;
export type RunMode = (typeof RUN_MODES)[number];

export const RUN_STATUSES = [
  "RUNNING",
  "AWAITING_HUMAN_SIGNOFF",
  "COMPLETED",
  "FAILED",
  "PAUSED",
] as const;
export type RunStatus = (typeof RUN_STATUSES)[number];

export const RUN_STAGES = [
  "INIT",
  "DRAFT",
  "JUDGE",
  "AUDIT",
  "REPAIR",
  "FINALIZE",
] as const;
export type RunStage = (typeof RUN_STAGES)[number];

export interface RunCheckpoint {
  readonly round: number;
  readonly spec: JsonValue;
  readonly audit: RoundAudit;
  readonly violations: readonly Violation[];
  readonly gaps: readonly FlowGap[];
  readonly feedback: JsonValue;
}

export interface RunStateRecord {
  readonly run_id: string;
  readonly page_id: string;
  readonly mode: RunMode;
  readonly status: RunStatus;
  readonly stage: RunStage;
  readonly owner_pid: number;
  readonly created_at: string;
  readonly updated_at: string;
  readonly last_completed_round: number;
  readonly max_rounds: number;
  readonly resume_count: number;
  readonly tokens_used: number;
  readonly max_tokens_budget: number;
  readonly request: ProposeStoryRequest;
  readonly checkpoint: RunCheckpoint | null;
  readonly final_result: ProposeResult | null;
  readonly last_error: Failure | null;
  readonly driver_source?: DriverSource;
  /** Committed version an external run started from. */
  readonly base_version?: number;
}

export interface RoundSnapshot {
  readonly run_id: string;
  readonly page_id: string;
  readonly round: number;
  readonly timestamp: string;
  readonly spec: JsonValue;
  readonly violations: readonly Violation[];
  readonly gaps: readonly FlowGap[];
  readonly audit: RoundAudit;
  readonly extra?: JsonValue;
  readonly driver_source?: DriverSource;
  readonly round_diff?: SpecDiff;
}

export interface RoundManifestEntry {
  readonly round: number;
  readonly run_id: string;
  readonly file: string;
  readonly timestamp: string;
  readonly violation_count: number;
  readonly gap_count: number;
  readonly converged: boolean;
}

export interface RoundManifest {
  readonly page_id: string;
  readonly updated_at: string;
  readonly rounds: readonly RoundManifestEntry[];
  readonly latest_round?: number;
  readonly driver_source?: DriverSource;
}

export interface StartRunCall {
  readonly request: ProposeStoryRequest;
  readonly paths: RuntimePaths;
  readonly runs_dir: string;
  readonly preview_dir: string;
  readonly mode: RunMode;
  readonly max_tokens_budget?: number;
}

export type StartRunResult =
  | {
      readonly ok: true;
      readonly run: RunStateRecord;
      readonly result: ProposeResult | null;
    }
  | { readonly ok: false; readonly error: Failure };

export interface GetRunCall {
  readonly runs_dir: string;
  readonly run_id: string;
}

export interface ResumeRunCall {
  readonly runs_dir: string;
  readonly preview_dir: string;
  readonly paths: RuntimePaths;
  readonly run_id: string;
  readonly mode?: RunMode;
}

export type RunStatusResult =
  | { readonly ok: true; readonly run: RunStateRecord }
  | { readonly ok: false; readonly error: Failure };

export interface PlaygroundRunRequest {
  readonly page_id: string;
  readonly user_story: string;
  readonly domain_packs?: readonly string[];
  readonly max_rounds: number;
  readonly reference_artifacts: readonly ReferenceArtifact[];
}

export interface RecordRoundRequest {
  /** Null starts a new run at round 1. */
  readonly run_id: string | null;
  readonly page_id: string;
  readonly round_index: number;
  readonly candidate_spec: JsonValue;
  readonly critic_gaps: readonly FlowGap[];
  readonly domain_packs: readonly string[];
  readonly e2e_scenarios: readonly E2eScenario[];
}

export interface RecordRoundCall {
  readonly request: RecordRoundRequest;
  readonly paths: RuntimePaths;
  readonly runs_dir: string;
  readonly preview_dir: string;
}

export type RecordRoundResult =
  | {
      readonly ok: true;
      readonly run_id: string;
      readonly page_id: string;
      readonly round_index: number;
      readonly status: "PASS" | "RETRY";
      readonly violations: readonly Violation[];
      readonly round_diff: SpecDiff;
      readonly next_hotspot_zones: readonly string[];
      readonly candidate_id: string | null;
    }
  | Failure;
