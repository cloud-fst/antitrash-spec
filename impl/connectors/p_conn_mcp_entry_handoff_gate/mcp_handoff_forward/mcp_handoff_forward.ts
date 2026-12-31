import {
  readHandoffBundle,
  verifyHandoffJoin,
} from "../../../p_handoff_gate/handoff_plane_compose/handoff_plane_compose";
import type {
  HandoffReadCall,
  HandoffReadResult,
  JoinVerifyCall,
  JoinVerifyResult,
} from "../../../p_ssot/ssot_handoff_contract/ssot_handoff_contract";
import { projectHandoffRead, projectJoinVerify } from "../mcp_handoff_project/mcp_handoff_project";

export function forwardVerifyJoin(call: JoinVerifyCall): JoinVerifyResult {
  return verifyHandoffJoin(projectJoinVerify(call));
}

export function forwardReadHandoff(call: HandoffReadCall): HandoffReadResult {
  return readHandoffBundle(projectHandoffRead(call));
}
