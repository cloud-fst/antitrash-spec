import type { JsonValue } from "../../p_ssot/ssot_axiom_schema/ssot_axiom_schema";
import type { FlowGap, ProposeCall, ProposeResult, RoundAudit } from "../../p_ssot/ssot_mcp_contract/ssot_mcp_contract";
import type { Violation } from "../../p_ssot/ssot_rule_catalog/ssot_rule_catalog";
import type {
  GetRunCall,
  RecordRoundCall,
  RecordRoundResult,
  ResumeRunCall,
  RoundSnapshot,
  RunStateRecord,
  RunStatusResult,
  StartRunCall,
  StartRunResult,
} from "../../p_ssot/ssot_run_state/ssot_run_state";

export interface RoundCompleteEvent {
  readonly round: number;
  readonly spec: JsonValue;
  readonly audit: RoundAudit;
  readonly violations: readonly Violation[];
  readonly gaps: readonly FlowGap[];
  readonly feedback: JsonValue;
  readonly tokens_used: number;
}

export interface PipelineResumeState {
  readonly start_round: number;
  readonly initial_tokens_used: number;
  readonly initial_audit: readonly RoundAudit[];
  readonly initial_feedback: JsonValue;
  readonly initial_violations: readonly Violation[];
  readonly initial_gaps: readonly FlowGap[];
}

export interface PipelineRunOptions {
  readonly onRoundComplete?: (event: RoundCompleteEvent) => void;
  readonly resume?: PipelineResumeState;
  readonly max_tokens_budget?: number;
}

export type WriteRoundSnapshot = (previewDir: string, snapshot: RoundSnapshot) => void;

export interface RunStore {
  readonly mintId: () => string;
  readonly write: (runsDir: string, record: RunStateRecord) => void;
  readonly read: (runsDir: string, runId: string) => RunStateRecord | null;
}

export interface RunDispatcher {
  readonly startRun: (call: StartRunCall) => Promise<StartRunResult>;
  readonly getRun: (call: GetRunCall) => RunStatusResult;
  readonly resumeRun: (call: ResumeRunCall) => Promise<RunStatusResult>;
  readonly proposeStory: (call: ProposeCall) => Promise<ProposeResult>;
  readonly recordExternalRound: (call: RecordRoundCall) => RecordRoundResult;
}
