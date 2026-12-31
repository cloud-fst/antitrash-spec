import { expect, test } from "bun:test";
import { forwardGetPage, forwardValidateSpec } from "../../../../impl/connectors/p_conn_mcp_entry_spec_core/mcp_core_forward/mcp_core_forward";

test("forwards calls to the target plane", async () => {
  expect(forwardValidateSpec({ spec: {}, domain_packs: [] }).status).toBe("FAIL");
  expect(forwardGetPage({ store_dir: "/nonexistent-store", page_id: "missing" }).ok).toBe(false);
});
