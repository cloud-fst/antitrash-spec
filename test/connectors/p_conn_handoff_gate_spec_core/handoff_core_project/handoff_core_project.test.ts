import { expect, test } from "bun:test";
import { projectSpecRead } from "../../../../impl/connectors/p_conn_handoff_gate_spec_core/handoff_core_project/handoff_core_project";

test("purely projects PageRef for @P_conn_handoff_gate_spec_core", () => {
  expect(projectSpecRead({ store_dir: "/s", page_id: "p1" })).toEqual({ store_dir: "/s", page_id: "p1" });
});
