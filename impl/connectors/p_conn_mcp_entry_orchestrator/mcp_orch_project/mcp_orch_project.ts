/** Wire shapes for @P_conn_mcp_entry_orchestrator. */

import type { ProposeCall, ProposeResult, ResolvePageScenariosCall, ResolvePageScenariosResult, ScenarioListResult } from "../../../p_ssot/ssot_mcp_contract/ssot_mcp_contract";
import type {
  GetRunCall,
  RecordRoundCall,
  RecordRoundResult,
  ResumeRunCall,
  RunStatusResult,
  StartRunCall,
  StartRunResult,
} from "../../../p_ssot/ssot_run_state/ssot_run_state";
import type { ScenarioQuery } from "../../../p_ssot/ssot_scenario_query/ssot_scenario_query";

export type ProposeStoryCall = ProposeCall;
export type ProposeStoryReply = Promise<ProposeResult>;
export type ListScenariosCall = ScenarioQuery;
export type ListScenariosReply = ScenarioListResult;
export type ResolveScenariosCall = ResolvePageScenariosCall;
export type ResolveScenariosReply = ResolvePageScenariosResult;
export type RecordExternalRoundCall = RecordRoundCall;
export type RecordExternalRoundReply = RecordRoundResult;

export type WireCall = ProposeStoryCall | ListScenariosCall | StartRunCall | GetRunCall | ResumeRunCall | ResolveScenariosCall | RecordExternalRoundCall;
export type WireReply =
  | ProposeStoryReply
  | ListScenariosReply
  | Promise<StartRunResult>
  | RunStatusResult
  | Promise<RunStatusResult>
  | ResolveScenariosReply
  | RecordExternalRoundReply;
