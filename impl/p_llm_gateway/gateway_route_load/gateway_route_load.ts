/** Loads the operator role routing config named by MODELS_CONFIG_PATH. */

import { readFileSync } from "node:fs";
import { z } from "zod";
import { LOOP_ROLES } from "../../p_ssot/ssot_invoke_contract/ssot_invoke_contract";
import type { GatewayConfig } from "../gateway_route_port/gateway_route_port";
import example from "./models.example.json";

export class GatewayConfigError extends Error {
  constructor(message: string) {
    super(message);
    this.name = "GatewayConfigError";
  }
}

const base = { model_id: z.string().min(1), temperature: z.number().min(0).max(2) };
const keyEnv = z.string().regex(/^[A-Z][A-Z0-9_]*$/);
const url = z.url({ protocol: /^https?$/ });
const count = z.number().int().min(0);
const positive = z.number().int().min(1);

const route = z.discriminatedUnion("provider", [
  z.strictObject({ ...base, provider: z.literal("openai_compatible"), base_url: url, api_key_env: keyEnv.nullable() }),
  z.strictObject({ ...base, provider: z.enum(["gemini", "anthropic"]), base_url: url.nullable(), api_key_env: keyEnv }),
]);

const [generator, critic, compiler] = LOOP_ROLES;
const configSchema = z.strictObject({
  routes: z.strictObject({ [generator]: route, [critic]: route, [compiler]: route }),
  limits: z.strictObject({
    timeout_ms: positive,
    max_retries: count.max(10),
    backoff_base_ms: count,
    max_schema_repairs: count.max(10),
    max_output_tokens: positive,
    max_tokens_budget: positive,
    max_rounds: positive,
  }),
});

export function parseGatewayConfig(raw: unknown): GatewayConfig {
  const parsed = configSchema.safeParse(raw);
  if (parsed.success) return parsed.data;
  const issues = parsed.error.issues.map((i) => `${i.path.join(".") || "$"}: ${i.message}`).join("; ");
  throw new GatewayConfigError(`Invalid model routing config: ${issues}`);
}

/** The shipped example. It documents the format and is never used implicitly. */
export function exampleGatewayConfig(): GatewayConfig {
  return parseGatewayConfig(example);
}

const HOW_TO = `Copy impl/p_llm_gateway/gateway_route_load/models.example.json (roles: ${Object.keys(example.routes).join(", ")}) and point MODELS_CONFIG_PATH at it.`;

export function loadGatewayConfig(env: Readonly<Record<string, string | undefined>> = process.env): GatewayConfig {
  const path = env.MODELS_CONFIG_PATH;
  if (!path) throw new GatewayConfigError(`MODELS_CONFIG_PATH is not set. ${HOW_TO}`);
  let raw: unknown;
  try {
    raw = JSON.parse(readFileSync(path, "utf8"));
  } catch (err) {
    throw new GatewayConfigError(`Cannot read model routing config ${path}: ${(err as Error).message}. ${HOW_TO}`);
  }
  return parseGatewayConfig(raw);
}
