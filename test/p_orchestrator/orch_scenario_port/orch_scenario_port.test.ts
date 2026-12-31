import { expect, test } from "bun:test";
import type { ResolveScenarios } from "../../../impl/p_orchestrator/orch_scenario_port/orch_scenario_port";
import { resolveScenarios } from "../../../impl/p_orchestrator/orch_scenario_load/orch_scenario_load";

// DUMMY: orch_scenario_port declares types only; executable body count is 0.
export const DUMMY = true;

test("source satisfies the port", () => {
  const resolve: ResolveScenarios = resolveScenarios;
  expect(resolve({ category: "nng" }).length).toBeGreaterThan(0);
});
