import { expect, test } from "bun:test";
import { forwardListScenarios, forwardResolvePageScenarios } from "../../../../impl/connectors/p_conn_mcp_entry_orchestrator/mcp_orch_forward/mcp_orch_forward";

test("forwards calls to the target plane", async () => {
  expect(forwardListScenarios({ category: "nng" }).ok).toBe(true);
  expect(forwardListScenarios({ category: "nope" } as any).ok).toBe(false);
  const resolved = forwardResolvePageScenarios({
    store_dir: "/nonexistent-store",
    page_id: "admin_shell_d12",
    base_spec: null,
    draft_summary: null,
    round_index: 1,
    hotspot_zones: [],
    max_scenarios: 4,
  });
  expect(resolved.ok).toBe(true);
});
