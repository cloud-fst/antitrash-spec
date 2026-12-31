/** Abstract structured invocation port. */

import type { z } from "zod";
import type { InvokeRequest, InvokeResult, LoopRole, RunBudget, TokenUsage } from "../../p_ssot/ssot_invoke_contract/ssot_invoke_contract";
import type { Clock, ProviderCall, Sleep } from "../gateway_provider_port/gateway_provider_port";
import type { GatewayConfig } from "../gateway_route_port/gateway_route_port";
import type { TraceSink } from "../gateway_trace_port/gateway_trace_port";

export type StructuredCall<T> = {
  readonly role: LoopRole;
  readonly systemPrompt: string;
  readonly userPrompt: string;
  readonly zodSchema: z.ZodType<T>;
  readonly temperature?: number;
  readonly budget: RunBudget;
};

export type StructuredResult<T> = {
  readonly data: T;
  readonly usage: TokenUsage;
  readonly latency_ms: number;
  readonly model_id: string;
};

export type InvokeStructured = <T>(call: StructuredCall<T>) => Promise<StructuredResult<T>>;
export type InvokeWire = (request: InvokeRequest) => Promise<InvokeResult>;

export type GatewayDeps = {
  readonly config: GatewayConfig;
  readonly provider: ProviderCall;
  readonly trace: TraceSink;
  readonly now: Clock;
  readonly sleep: Sleep;
};
