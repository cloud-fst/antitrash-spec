/** Retry, repair, and budget policy for one stateless structured call. */

import { z } from "zod";
import type { JsonValue } from "../../p_ssot/ssot_axiom_schema/ssot_axiom_schema";
import type { GatewayErrorCode, InvokeRequest, InvokeResult, TokenUsage } from "../../p_ssot/ssot_invoke_contract/ssot_invoke_contract";
import type { GatewayDeps, InvokeStructured, InvokeWire, StructuredCall, StructuredResult } from "../gateway_invoke_port/gateway_invoke_port";
import type { ProviderFailureKind, ProviderRequest } from "../gateway_provider_port/gateway_provider_port";
import type { RoleRoute } from "../gateway_route_port/gateway_route_port";
import type { TraceRecord } from "../gateway_trace_port/gateway_trace_port";

export class GatewayError extends Error {
  constructor(
    readonly code: GatewayErrorCode,
    message: string,
    readonly usage: TokenUsage = { tokens_in: 0, tokens_out: 0 },
  ) {
    super(message);
    this.name = "GatewayError";
  }
}

export class UnmappedRoleError extends Error {
  constructor(role: string) {
    super(`Unmapped gateway role ${JSON.stringify(role)}.`);
    this.name = "UnmappedRoleError";
  }
}

const FAILURE_CODES: { readonly [K in ProviderFailureKind]: GatewayErrorCode } = {
  retryable: "PROVIDER_UNAVAILABLE",
  rejected: "PROVIDER_REJECTED",
  unavailable: "PROVIDER_UNAVAILABLE",
  timeout: "TIMEOUT",
  misconfigured: "CONFIG_INVALID",
};

const MAX_FEEDBACK = 2000;

type Parsed<T> = { ok: true; data: T } | { ok: false; problem: string };

function parseOutput<T>(text: string, schema: z.ZodType<T>): Parsed<T> {
  const fenced = /^\s*```(?:json)?\s*([\s\S]*?)\s*```\s*$/i.exec(text);
  let raw: unknown;
  try {
    raw = JSON.parse(fenced?.[1] ?? text);
  } catch (err) {
    return { ok: false, problem: `Output is not JSON: ${(err as Error).message}` };
  }
  const result = schema.safeParse(raw);
  if (result.success) return { ok: true, data: result.data };
  const issues = result.error.issues.map((i) => `${i.path.join(".") || "$"}: ${i.message}`);
  return { ok: false, problem: issues.join("\n").slice(0, MAX_FEEDBACK) };
}

function routeFor(deps: GatewayDeps, role: string): RoleRoute {
  if (!Object.hasOwn(deps.config.routes, role)) throw new UnmappedRoleError(role);
  return (deps.config.routes as Record<string, RoleRoute>)[role]!;
}

async function run<T>(deps: GatewayDeps, call: StructuredCall<T>, schemaText: string): Promise<StructuredResult<T>> {
  const route = routeFor(deps, call.role);
  const limits = deps.config.limits;
  const started = deps.now();
  const system_prompt = `${call.systemPrompt}\n\nReply with one JSON value only, matching this JSON Schema:\n${schemaText}`;
  let tokens_in = 0;
  let tokens_out = 0;
  let retry_count = 0;
  let schema_retry_count = 0;
  let user_prompt = call.userPrompt;

  const usage = (): TokenUsage => ({ tokens_in, tokens_out });
  const remaining = () => limits.max_tokens_budget - call.budget.tokens_used - tokens_in - tokens_out;
  const trace = (outcome: TraceRecord["outcome"], latency_ms: number) =>
    deps.trace({ role: call.role, round: call.budget.round, provider: route.provider, model_id: route.model_id, tokens_in, tokens_out, latency_ms, retry_count, schema_retry_count, outcome });
  const abort = (code: GatewayErrorCode, message: string): never => {
    trace(code, deps.now() - started);
    throw new GatewayError(code, message, usage());
  };

  if (call.budget.round > limits.max_rounds) abort("ROUNDS_EXCEEDED", `Round ${call.budget.round} exceeds max_rounds ${limits.max_rounds}.`);

  const attempt = async (): Promise<string> => {
    for (let tries = 0; ; tries++) {
      if (remaining() <= 0) abort("BUDGET_EXCEEDED", `Token budget ${limits.max_tokens_budget} is exhausted.`);
      const request: ProviderRequest = {
        route,
        system_prompt,
        user_prompt,
        temperature: call.temperature ?? route.temperature,
        timeout_ms: limits.timeout_ms,
        max_output_tokens: Math.min(limits.max_output_tokens, remaining()),
      };
      const res = await deps.provider(request);
      if (res.ok) {
        tokens_in += res.usage.tokens_in;
        tokens_out += res.usage.tokens_out;
        return res.text;
      }
      if (res.kind !== "retryable" || tries >= limits.max_retries) return abort(FAILURE_CODES[res.kind], res.message);
      retry_count++;
      await deps.sleep(limits.backoff_base_ms * 2 ** tries);
    }
  };

  for (;;) {
    const parsed = parseOutput(await attempt(), call.zodSchema);
    if (parsed.ok) {
      const latency_ms = deps.now() - started;
      trace("OK", latency_ms);
      return { data: parsed.data, usage: usage(), latency_ms, model_id: route.model_id };
    }
    if (schema_retry_count >= limits.max_schema_repairs) return abort("SCHEMA_REPAIR_EXHAUSTED", `Output failed the schema: ${parsed.problem}`);
    schema_retry_count++;
    user_prompt = `${call.userPrompt}\n\nYour previous reply was invalid. Fix these problems and reply again:\n${parsed.problem}`;
  }
}

export function createInvoker(deps: GatewayDeps): InvokeStructured {
  return (call) => run(deps, call, JSON.stringify(z.toJSONSchema(call.zodSchema, { io: "input", unrepresentable: "any" })));
}

function bindSchema(jsonSchema: JsonValue): z.ZodType<JsonValue> {
  try {
    if (jsonSchema === null || typeof jsonSchema !== "object" || Array.isArray(jsonSchema)) throw new Error("expected an object");
    return z.fromJSONSchema(jsonSchema as z.core.JSONSchema.JSONSchema) as z.ZodType<JsonValue>;
  } catch (err) {
    throw new GatewayError("SCHEMA_INVALID", `Invalid JSON Schema: ${(err as Error).message}`);
  }
}

/** Wire entry: rebuilds the Zod schema from JSON Schema and maps failures to a result. */
export function createWireInvoker(deps: GatewayDeps): InvokeWire {
  return async (req: InvokeRequest): Promise<InvokeResult> => {
    routeFor(deps, req.role);
    try {
      const out = await run(
        deps,
        {
          role: req.role,
          systemPrompt: req.system_prompt,
          userPrompt: req.user_prompt,
          zodSchema: bindSchema(req.json_schema),
          temperature: req.temperature ?? undefined,
          budget: req.budget,
        },
        JSON.stringify(req.json_schema),
      );
      return { ok: true, ...out };
    } catch (err) {
      if (err instanceof GatewayError) return { ok: false, code: err.code, message: err.message, usage: err.usage };
      throw err;
    }
  };
}
