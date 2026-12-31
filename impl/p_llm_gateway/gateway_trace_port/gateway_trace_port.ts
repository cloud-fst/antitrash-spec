/** Abstract trace sink port. Records carry no prompts, keys, or headers. */

import type { GatewayErrorCode, LoopRole } from "../../p_ssot/ssot_invoke_contract/ssot_invoke_contract";

export type TraceRecord = {
  readonly role: LoopRole;
  readonly round: number;
  readonly provider: string;
  readonly model_id: string;
  readonly tokens_in: number;
  readonly tokens_out: number;
  readonly latency_ms: number;
  readonly retry_count: number;
  readonly schema_retry_count: number;
  readonly outcome: "OK" | GatewayErrorCode;
};

export type TraceSink = (record: TraceRecord) => void;
