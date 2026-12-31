/** Pure forwarding for @P_conn_mcp_entry_orchestrator. */

import { getRun, listScenarios, proposeStory, recordExternalRound, resolvePageScenarios, resumeRun, startRun } from "../../../p_orchestrator/orch_plane_compose/orch_plane_compose";
import type {
  GetRunCall,
  ResumeRunCall,
  RunStatusResult,
  StartRunCall,
  StartRunResult,
} from "../../../p_ssot/ssot_run_state/ssot_run_state";
import type {
  ListScenariosCall,
  ListScenariosReply,
  ProposeStoryCall,
  ProposeStoryReply,
  RecordExternalRoundCall,
  RecordExternalRoundReply,
  ResolveScenariosCall,
  ResolveScenariosReply,
} from "../mcp_orch_project/mcp_orch_project";

export function forwardProposeStory(call: ProposeStoryCall): ProposeStoryReply {
  return proposeStory(call);
}

export function forwardListScenarios(call: ListScenariosCall): ListScenariosReply {
  return listScenarios(call);
}

export function forwardStartRun(call: StartRunCall): Promise<StartRunResult> {
  return startRun(call);
}

export function forwardGetRun(call: GetRunCall): RunStatusResult {
  return getRun(call);
}

export function forwardResumeRun(call: ResumeRunCall): Promise<RunStatusResult> {
  return resumeRun(call);
}

export function forwardResolvePageScenarios(call: ResolveScenariosCall): ResolveScenariosReply {
  return resolvePageScenarios(call);
}

export function forwardRecordExternalRound(call: RecordExternalRoundCall): RecordExternalRoundReply {
  return recordExternalRound(call);
}
