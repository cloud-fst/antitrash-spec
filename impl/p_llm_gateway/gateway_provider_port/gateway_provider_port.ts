/** Abstract provider port. One call is one stateless attempt. */

import type { TokenUsage } from "../../p_ssot/ssot_invoke_contract/ssot_invoke_contract";
import type { RoleRoute } from "../gateway_route_port/gateway_route_port";

export type ProviderRequest = {
  readonly route: RoleRoute;
  readonly system_prompt: string;
  readonly user_prompt: string;
  readonly temperature: number;
  readonly timeout_ms: number;
  readonly max_output_tokens: number;
};

export type ProviderFailureKind = "retryable" | "rejected" | "unavailable" | "timeout" | "misconfigured";

export type ProviderResponse =
  | { readonly ok: true; readonly text: string; readonly usage: TokenUsage }
  | { readonly ok: false; readonly kind: ProviderFailureKind; readonly status: number | null; readonly message: string };

export type ProviderCall = (call: ProviderRequest) => Promise<ProviderResponse>;
export type Clock = () => number;
export type Sleep = (ms: number) => Promise<void>;
