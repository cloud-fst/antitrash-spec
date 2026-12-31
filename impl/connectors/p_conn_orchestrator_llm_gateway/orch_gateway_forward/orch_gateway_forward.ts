/** Pure forwarding for @P_conn_orchestrator_llm_gateway. */

import { invokeStructured } from "../../../p_llm_gateway/gateway_plane_compose/gateway_plane_compose";
import type { InvokeStructuredCall, InvokeStructuredReply } from "../orch_gateway_project/orch_gateway_project";

export function forwardInvokeStructured(call: InvokeStructuredCall): InvokeStructuredReply {
  return invokeStructured(call);
}
