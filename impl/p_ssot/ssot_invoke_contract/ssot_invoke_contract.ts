/** Inert wire shapes for one stateless structured model call. */

import type { JsonValue } from "../ssot_axiom_schema/ssot_axiom_schema";

export const LOOP_ROLES = ["generator", "critic", "compiler"] as const;
export type LoopRole = (typeof LOOP_ROLES)[number];

export type TokenUsage = {
  readonly tokens_in: number;
  readonly tokens_out: number;
};

/** Caller-held run accounting. The gateway keeps none between calls. */
export type RunBudget = {
  readonly round: number;
  readonly tokens_used: number;
};

export type InvokeRequest = {
  readonly role: LoopRole;
  readonly system_prompt: string;
  readonly user_prompt: string;
  readonly json_schema: JsonValue;
  readonly temperature: number | null;
  readonly budget: RunBudget;
  readonly trace_path: string;
};

export type GatewayErrorCode =
  | "CONFIG_INVALID"
  | "SCHEMA_INVALID"
  | "SCHEMA_REPAIR_EXHAUSTED"
  | "PROVIDER_REJECTED"
  | "PROVIDER_UNAVAILABLE"
  | "TIMEOUT"
  | "BUDGET_EXCEEDED"
  | "ROUNDS_EXCEEDED";

export type InvokeResult =
  | {
      readonly ok: true;
      readonly data: JsonValue;
      readonly usage: TokenUsage;
      readonly latency_ms: number;
      readonly model_id: string;
    }
  | {
      readonly ok: false;
      readonly code: GatewayErrorCode;
      readonly message: string;
      readonly usage: TokenUsage;
    };
