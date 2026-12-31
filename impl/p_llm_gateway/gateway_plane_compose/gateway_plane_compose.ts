/** Composition root of @P_llm_gateway. invokeStructured is the sole upward surface. */

import { LOOP_ROLES, type InvokeRequest, type InvokeResult } from "../../p_ssot/ssot_invoke_contract/ssot_invoke_contract";
import { createWireInvoker, UnmappedRoleError } from "../gateway_invoke_core/gateway_invoke_core";
import type { InvokeWire } from "../gateway_invoke_port/gateway_invoke_port";
import { callProvider, now, sleep } from "../gateway_provider_call/gateway_provider_call";
import { GatewayConfigError, loadGatewayConfig } from "../gateway_route_load/gateway_route_load";
import { createTraceSink } from "../gateway_trace_write/gateway_trace_write";

export const invokeStructured: InvokeWire = async (request: InvokeRequest): Promise<InvokeResult> => {
  if (!LOOP_ROLES.includes(request.role)) throw new UnmappedRoleError(request.role);
  let invoke: InvokeWire;
  try {
    invoke = createWireInvoker({ config: loadGatewayConfig(), provider: callProvider, trace: createTraceSink(request.trace_path), now, sleep });
  } catch (err) {
    if (err instanceof GatewayConfigError) return { ok: false, code: "CONFIG_INVALID", message: err.message, usage: { tokens_in: 0, tokens_out: 0 } };
    throw err;
  }
  return invoke(request);
};
