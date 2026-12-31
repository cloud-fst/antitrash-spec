import { expect, test } from "bun:test";
import {
  lintLayoutGrid,
  proposeLayoutGrid,
} from "../../../impl/p_design_core/design_layout_lint/design_layout_lint";

const sampleSpec = {
  schema_version: "1" as const,
  spatial: {
    page_id: "orders_list",
    title: "Orders",
    route_pattern: "/orders",
    inherits_base_shell: true,
    zones: [
      { zone_id: "top_bar", component: "topbar" as const, label: "Top", elements: [] },
      { zone_id: "main_table", component: "data_table" as const, label: "Table", elements: [] },
      { zone_id: "edit_drawer", component: "overlay_drawer" as const, label: "Drawer", elements: [] },
    ],
  },
  dictionary: { fields: [] },
  discrete_states: { zones: [] },
  transitions: { transitions: [] },
  navigation: { required_context: [], url_search_params: [], cold_start_invariant: { on_empty_context: "not_applicable" as const, max_url_replaces: 0 as const } },
};

test("proposeLayoutGrid produces Open Props compliant 1:1 zone grid passing lintLayoutGrid", () => {
  const grid = proposeLayoutGrid(sampleSpec, "list_with_drawer", "2");
  expect(grid.flow_version).toBe("2");
  expect(grid.zones).toHaveLength(3);
  const lint = lintLayoutGrid(grid, sampleSpec);
  expect(lint.ok).toBe(true);
  expect(lint.violations).toHaveLength(0);
});

test("lintLayoutGrid catches spacing, max_width_ch, elevation, and zone mismatch violations", () => {
  const bad = {
    schema_version: "1.0.0" as const,
    page_id: "orders_list",
    flow_version: "2",
    layout_archetype: "list_with_drawer" as const,
    spacing_scale: [4, 8, 12, 16, 24, 32, 48] as const,
    zones: [
      { zone_id: "top_bar", padding: 13 as never, gap: 8 as const, max_width_ch: 90, elevation_level: 5 as never },
      { zone_id: "ghost_zone", padding: 16 as const, gap: 12 as const, max_width_ch: 60, elevation_level: 1 as const },
    ],
  };
  const lint = lintLayoutGrid(bad, sampleSpec);
  expect(lint.ok).toBe(false);
  const codes = lint.violations.map((v) => v.code);
  expect(codes).toContain("INVALID_SPACING_STEP");
  expect(codes).toContain("MAX_WIDTH_EXCEEDED");
  expect(codes).toContain("INVALID_ELEVATION_LEVEL");
  expect(codes).toContain("EXTRA_ZONE_IN_LAYOUT");
  expect(codes).toContain("ZONE_MISSING_FROM_LAYOUT");
});
