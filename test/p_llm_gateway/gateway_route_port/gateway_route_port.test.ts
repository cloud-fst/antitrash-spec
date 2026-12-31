import { expect, test } from "bun:test";
import { exampleGatewayConfig } from "../../../impl/p_llm_gateway/gateway_route_load/gateway_route_load";

// DUMMY: gateway_route_port declares types only; executable body count is 0.
export const DUMMY = true;

test("config shape covers every role", () => {
  expect(Object.keys(exampleGatewayConfig().routes).sort()).toEqual(["compiler", "critic", "generator"]);
});
