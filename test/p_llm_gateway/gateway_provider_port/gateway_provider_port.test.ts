import { expect, test } from "bun:test";
import type { ProviderCall } from "../../../impl/p_llm_gateway/gateway_provider_port/gateway_provider_port";

// DUMMY: gateway_provider_port declares types only; executable body count is 0.
export const DUMMY = true;

test("provider call shape is implementable", () => {
  const call: ProviderCall = async () => ({ ok: false, kind: "timeout", status: null, message: "t" });
  expect(typeof call).toBe("function");
});
