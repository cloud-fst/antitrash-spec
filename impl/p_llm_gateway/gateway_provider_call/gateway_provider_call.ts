/** The only site that touches vendor model SDKs. */

import { createAnthropic } from "@ai-sdk/anthropic";
import { createGoogle } from "@ai-sdk/google";
import { createOpenAI } from "@ai-sdk/openai";
import { APICallError, generateText, type LanguageModel } from "ai";
import type { Clock, ProviderCall, ProviderFailureKind, ProviderRequest, ProviderResponse, Sleep } from "../gateway_provider_port/gateway_provider_port";
import type { ProviderKind, RoleRoute } from "../gateway_route_port/gateway_route_port";

export class UnmappedProviderError extends Error {
  constructor(provider: string) {
    super(`Unmapped provider ${JSON.stringify(provider)}.`);
    this.name = "UnmappedProviderError";
  }
}

type Settings = { apiKey: string; baseURL?: string };

const MODELS: { readonly [K in ProviderKind]: (s: Settings, id: string) => LanguageModel } = {
  openai_compatible: (s, id) => createOpenAI(s).chat(id),
  gemini: (s, id) => createGoogle(s).chat(id),
  anthropic: (s, id) => createAnthropic(s).chat(id),
};

const KEYLESS = "keyless";

const fail = (kind: ProviderFailureKind, status: number | null, message: string): ProviderResponse => ({ ok: false, kind, status, message });

/** Provider messages may echo credentials, so only the status leaves this site. */
function classify(err: unknown, signal: AbortSignal, call: ProviderRequest): ProviderResponse {
  const who = `${call.route.provider}/${call.route.model_id}`;
  if (signal.aborted) return fail("timeout", null, `${who} timed out after ${call.timeout_ms} ms.`);
  if (APICallError.isInstance(err) && err.statusCode !== undefined) {
    const status = err.statusCode;
    const retryable = status === 429 || status >= 500;
    return fail(retryable ? "retryable" : "rejected", status, `${who} returned HTTP ${status}.`);
  }
  return fail("unavailable", null, `${who} is unreachable or returned an unusable response.`);
}

function keyFor(route: RoleRoute, env: Readonly<Record<string, string | undefined>>): string | null {
  if (route.api_key_env === null) return KEYLESS;
  return env[route.api_key_env] || null;
}

export function createProviderCall(env: Readonly<Record<string, string | undefined>>): ProviderCall {
  return async (call) => {
    const { route } = call;
    if (!Object.hasOwn(MODELS, route.provider)) throw new UnmappedProviderError(route.provider);
    const apiKey = keyFor(route, env);
    if (apiKey === null) return fail("misconfigured", null, `Environment variable ${route.api_key_env} is empty.`);
    const settings: Settings = route.base_url === null ? { apiKey } : { apiKey, baseURL: route.base_url };
    const signal = AbortSignal.timeout(call.timeout_ms);
    try {
      const res = await generateText({
        model: MODELS[route.provider](settings, route.model_id),
        instructions: call.system_prompt,
        prompt: call.user_prompt,
        temperature: call.temperature,
        maxOutputTokens: call.max_output_tokens,
        maxRetries: 0,
        abortSignal: signal,
      });
      // Some local servers omit usage; estimate so the budget still applies.
      const tokens_in = res.usage.inputTokens ?? Math.ceil((call.system_prompt.length + call.user_prompt.length) / 4);
      const tokens_out = res.usage.outputTokens ?? Math.ceil(res.text.length / 4);
      return { ok: true, text: res.text, usage: { tokens_in, tokens_out } };
    } catch (err) {
      return classify(err, signal, call);
    }
  };
}

export const callProvider: ProviderCall = (call) => createProviderCall(process.env)(call);
export const now: Clock = () => Date.now();
export const sleep: Sleep = (ms) => new Promise((resolve) => setTimeout(resolve, ms));
