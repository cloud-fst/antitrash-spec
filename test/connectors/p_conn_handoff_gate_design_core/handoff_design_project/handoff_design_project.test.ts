import { expect, test } from "bun:test";
import { projectDesignKey } from "../../../../impl/connectors/p_conn_handoff_gate_design_core/handoff_design_project/handoff_design_project";

test("purely projects design read key", () => {
  expect(projectDesignKey("/d", "theme_a")).toEqual({ design_dir: "/d", id: "theme_a" });
});
