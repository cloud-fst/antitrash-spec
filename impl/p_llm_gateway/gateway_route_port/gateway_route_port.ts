/** Closed shape of the role routing config. */

import type { LoopRole } from "../../p_ssot/ssot_invoke_contract/ssot_invoke_contract";

export type ProviderKind = "openai_compatible" | "gemini" | "anthropic";

type RouteBase = {
  readonly model_id: string;
  readonly temperature: number;
};

/** openai_compatible also covers vLLM, Ollama, and LiteLLM; a null key env means keyless. */
export type RoleRoute =
  | (RouteBase & { readonly provider: "openai_compatible"; readonly base_url: string; readonly api_key_env: string | null })
  | (RouteBase & { readonly provider: "gemini" | "anthropic"; readonly base_url: string | null; readonly api_key_env: string });

export type GatewayLimits = {
  readonly timeout_ms: number;
  readonly max_retries: number;
  readonly backoff_base_ms: number;
  readonly max_schema_repairs: number;
  readonly max_output_tokens: number;
  readonly max_tokens_budget: number;
  readonly max_rounds: number;
};

export type GatewayConfig = {
  readonly routes: { readonly [R in LoopRole]: RoleRoute };
  readonly limits: GatewayLimits;
};
