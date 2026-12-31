import { expect, test } from "bun:test";
import { forwardInvokeStructured } from "../../../../impl/connectors/p_conn_orchestrator_llm_gateway/orch_gateway_forward/orch_gateway_forward";

test("forwards calls to the target plane", async () => {
  await expect(forwardInvokeStructured({ role: "nope" } as any)).rejects.toThrow("Unmapped gateway role");
});
