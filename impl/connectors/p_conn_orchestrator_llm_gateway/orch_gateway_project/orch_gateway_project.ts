/** Wire shapes for @P_conn_orchestrator_llm_gateway. */

import type { InvokeRequest, InvokeResult } from "../../../p_ssot/ssot_invoke_contract/ssot_invoke_contract";

export type InvokeStructuredCall = InvokeRequest;
export type InvokeStructuredReply = Promise<InvokeResult>;

export type WireCall = InvokeStructuredCall;
export type WireReply = InvokeStructuredReply;
