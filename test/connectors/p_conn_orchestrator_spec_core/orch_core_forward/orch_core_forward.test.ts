import { expect, test } from "bun:test";
import { forwardDiffSpecs, forwardGetAxiomCatalog, forwardValidateSpec } from "../../../../impl/connectors/p_conn_orchestrator_spec_core/orch_core_forward/orch_core_forward";

test("forwards calls to the target plane", async () => {
  expect(forwardValidateSpec({ spec: {}, domain_packs: [] }).status).toBe("FAIL");
  expect(forwardGetAxiomCatalog().core_rules.length).toBeGreaterThan(0);
  expect(forwardDiffSpecs({ page_id: "p1", before: null, after: { ok: true } }).entries[0]?.op).toBe("add");
});
