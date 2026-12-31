import { expect, test } from "bun:test";
import {
  projectCompileCss,
  projectGenerateTheme,
  projectProposeLayout,
} from "../../../../impl/connectors/p_conn_mcp_entry_design_core/mcp_design_project/mcp_design_project";

test("purely projects design calls without mutation", () => {
  expect(projectGenerateTheme({ design_dir: "/d", seed_hex: "#1d4ed8", theme_id: "t1" })).toEqual({
    design_dir: "/d",
    seed_hex: "#1d4ed8",
    theme_id: "t1",
    brand_name: undefined,
  });
  expect(projectProposeLayout({ specs_dir: "/s", design_dir: "/d", page_id: "p1", layout_archetype: "dual_rail_shell" }).page_id).toBe("p1");
  expect(projectCompileCss({ design_dir: "/d", theme_id: "t1" }).theme_id).toBe("t1");
});
