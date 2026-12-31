import { expect, test } from "bun:test";
import { z } from "zod";
import { createInvoker, createWireInvoker, GatewayError, UnmappedRoleError } from "../../../impl/p_llm_gateway/gateway_invoke_core/gateway_invoke_core";
import type { ProviderRequest, ProviderResponse } from "../../../impl/p_llm_gateway/gateway_provider_port/gateway_provider_port";
import { exampleGatewayConfig } from "../../../impl/p_llm_gateway/gateway_route_load/gateway_route_load";
import type { TraceRecord } from "../../../impl/p_llm_gateway/gateway_trace_port/gateway_trace_port";

const ok = (text: string): ProviderResponse => ({ ok: true, text, usage: { tokens_in: 10, tokens_out: 5 } });
const err = (kind: any, status: number | null): ProviderResponse => ({ ok: false, kind, status, message: kind });
const call = { role: "critic" as const, systemPrompt: "sys", userPrompt: "usr", zodSchema: z.object({ n: z.number() }), budget: { round: 1, tokens_used: 0 } };

function setup(script: ProviderResponse[]) {
  const seen: ProviderRequest[] = [];
  const traces: TraceRecord[] = [];
  const sleeps: number[] = [];
  let t = 0;
  const deps = {
    config: exampleGatewayConfig(),
    provider: async (r: ProviderRequest) => {
      seen.push(r);
      t += 7;
      return script.shift()!;
    },
    trace: (r: TraceRecord) => void traces.push(r),
    now: () => t,
    sleep: async (ms: number) => void sleeps.push(ms),
  };
  return { deps, seen, traces, sleeps, invoke: createInvoker(deps) };
}

test("routes by role and returns data, usage, latency, and model", async () => {
  const s = setup([ok('```json\n{"n":1}\n```')]);
  const out = await s.invoke(call);
  expect(out).toEqual({ data: { n: 1 }, usage: { tokens_in: 10, tokens_out: 5 }, latency_ms: 7, model_id: s.deps.config.routes.critic.model_id });
  expect(s.seen[0]!.temperature).toBe(s.deps.config.routes.critic.temperature);
  expect(s.traces[0]).toMatchObject({ outcome: "OK", schema_retry_count: 0 });
});

test("repairs invalid output within the bound", async () => {
  const s = setup([ok("nope"), ok('{"n":"x"}'), ok('{"n":2}')]);
  expect((await s.invoke({ ...call, temperature: 1 })).data).toEqual({ n: 2 });
  expect(s.seen[2]!.user_prompt).toContain("n:");
  expect(s.seen[0]!.temperature).toBe(1);
  expect(s.traces[0]).toMatchObject({ schema_retry_count: 2, tokens_in: 30 });
  const bad = setup([ok("a"), ok("b"), ok("c")]);
  await expect(bad.invoke(call)).rejects.toMatchObject({ code: "SCHEMA_REPAIR_EXHAUSTED" });
  expect(bad.seen).toHaveLength(3);
});

test("backs off exponentially on retryable errors and fails fast otherwise", async () => {
  const s = setup([err("retryable", 429), err("retryable", 503), ok('{"n":1}')]);
  await s.invoke(call);
  expect(s.sleeps).toEqual([500, 1000]);
  const spent = setup(Array.from({ length: 4 }, () => err("retryable", 500)));
  await expect(spent.invoke(call)).rejects.toMatchObject({ code: "PROVIDER_UNAVAILABLE" });
  const fast = setup([err("rejected", 400)]);
  await expect(fast.invoke(call)).rejects.toBeInstanceOf(GatewayError);
  expect(fast.seen).toHaveLength(1);
  await expect(setup([err("timeout", null)]).invoke(call)).rejects.toMatchObject({ code: "TIMEOUT" });
});

test("enforces round and token budgets", async () => {
  const s = setup([ok("bad")]);
  const max = s.deps.config.limits.max_tokens_budget;
  await expect(s.invoke({ ...call, budget: { round: 6, tokens_used: 0 } })).rejects.toMatchObject({ code: "ROUNDS_EXCEEDED" });
  await expect(s.invoke({ ...call, budget: { round: 1, tokens_used: max } })).rejects.toMatchObject({ code: "BUDGET_EXCEEDED" });
  await expect(s.invoke({ ...call, budget: { round: 1, tokens_used: max - 10 } })).rejects.toMatchObject({ code: "BUDGET_EXCEEDED" });
  expect(s.seen[0]!.max_output_tokens).toBe(10);
});

test("throws on an unmapped role", async () => {
  const s = setup([]);
  await expect(s.invoke({ ...call, role: "poet" as any })).rejects.toBeInstanceOf(UnmappedRoleError);
});

test("wire entry rebuilds the schema and maps failures", async () => {
  const req: any = { role: "generator", system_prompt: "s", user_prompt: "u", json_schema: { type: "object", properties: { n: { type: "number" } }, required: ["n"] }, temperature: null, budget: call.budget, trace_path: "x" };
  const s = setup([ok("{}"), ok('{"n":3}'), err("rejected", 401)]);
  const wire = createWireInvoker(s.deps);
  expect(await wire(req)).toMatchObject({ ok: true, data: { n: 3 } });
  expect(await wire(req)).toMatchObject({ ok: false, code: "PROVIDER_REJECTED" });
  expect(await wire({ ...req, json_schema: null })).toMatchObject({ ok: false, code: "SCHEMA_INVALID" });
});
