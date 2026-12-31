import type {
  HandoffReadCall,
  JoinVerifyCall,
} from "../../../p_ssot/ssot_handoff_contract/ssot_handoff_contract";

export function projectJoinVerify(call: JoinVerifyCall): JoinVerifyCall {
  return {
    specs_dir: call.specs_dir,
    design_dir: call.design_dir,
    handoff_dir: call.handoff_dir,
    page_id: call.page_id,
    theme_id: call.theme_id,
    kit_version: call.kit_version,
  };
}

export function projectHandoffRead(call: HandoffReadCall): HandoffReadCall {
  return {
    handoff_dir: call.handoff_dir,
    page_id: call.page_id,
    version: call.version,
  };
}
