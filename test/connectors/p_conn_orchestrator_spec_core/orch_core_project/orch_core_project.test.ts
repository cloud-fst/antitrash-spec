import { expect, test } from "bun:test";
import type { WireCall } from "../../../../impl/connectors/p_conn_orchestrator_spec_core/orch_core_project/orch_core_project";

// DUMMY: orch_core_project declares types only; executable body count is 0.
export const DUMMY = true;

test("wire call shape accepts a value", () => {
  const call = {} as WireCall;
  expect(call).toBeDefined();
});
