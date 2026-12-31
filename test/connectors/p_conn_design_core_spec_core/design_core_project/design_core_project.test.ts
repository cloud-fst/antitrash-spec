import { expect, test } from "bun:test";
import { projectSpecRead } from "../../../../impl/connectors/p_conn_design_core_spec_core/design_core_project/design_core_project";

test("purely projects PageRef for @P_conn_design_core_spec_core", () => {
  expect(projectSpecRead({ store_dir: "/s", page_id: "p1" })).toEqual({ store_dir: "/s", page_id: "p1" });
});
