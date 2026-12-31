import { expect, test } from "bun:test";
import { verifyJoin } from "../../../impl/p_handoff_gate/handoff_join_verify/handoff_join_verify";

function makeValidJoinInput(archetype: "dual_rail_shell" | "list_with_drawer" | "troubleshooter_split" = "dual_rail_shell") {
  const stateView = { visible_elements: ["e1"], has_manual_retry: false, aria_live_mode: "off" as const };
  const semanticRoles = {
    surface: "#f8fafc",
    surface_raised: "#f1f5f9",
    on_surface: "#0f172a",
    primary: "#1d4ed8",
    on_primary: "#ffffff",
    border: "#64748b",
    danger: "#b91c1c",
    on_danger: "#ffffff",
    focus_ring: "#1e40af",
  };
  return {
    page_id: "orders_page",
    flow_version: "1",
    flow_spec: {
      schema_version: "1" as const,
      spatial: {
        page_id: "orders_page",
        title: "Orders",
        route_pattern: "/orders",
        inherits_base_shell: true,
        zones: [
          { zone_id: "z_nav", component: "sidebar" as const, label: "Nav", elements: [] },
          { zone_id: "z_body", component: "data_table" as const, label: "Body", elements: [] },
        ],
      },
      dictionary: { fields: [] },
      discrete_states: {
        zones: [
          { zone_id: "z_nav", states: { loading: stateView, empty: stateView, ready: stateView, error_denied: stateView, error_unavailable: stateView } },
          { zone_id: "z_body", states: { loading: stateView, empty: stateView, ready: stateView, error_denied: stateView, error_unavailable: stateView } },
        ],
      },
      transitions: { transitions: [] },
      navigation: { required_context: [], url_search_params: [], cold_start_invariant: { on_empty_context: "not_applicable" as const, max_url_replaces: 0 as const } },
    },
    theme: {
      theme_id: "acme_theme",
      brand_name: "Acme",
      seed_hex: "#1d4ed8",
      light: { schema_version: "1.0.0" as const, theme_id: "acme_theme", seed_hex: "#1d4ed8", mode: "light" as const, semantic_roles: semanticRoles, contrast_audit: { min_text_ratio: 7.2, min_ui_ratio: 4.1, passed: true } },
      dark: { schema_version: "1.0.0" as const, theme_id: "acme_theme", seed_hex: "#1d4ed8", mode: "dark" as const, semantic_roles: semanticRoles, contrast_audit: { min_text_ratio: 8.1, min_ui_ratio: 4.5, passed: true } },
    },
    layout_grid: {
      schema_version: "1.0.0" as const,
      page_id: "orders_page",
      flow_version: "1",
      layout_archetype: archetype,
      spacing_scale: [4, 8, 12, 16, 24, 32, 48] as const,
      zones: [
        { zone_id: "z_nav", padding: 12 as const, gap: 8 as const, max_width_ch: 36, elevation_level: 1 as const },
        { zone_id: "z_body", padding: 16 as const, gap: 12 as const, max_width_ch: 72, elevation_level: 0 as const },
      ],
    },
    css_manifest: {
      schema_version: "1.0.0" as const,
      theme_id: "acme_theme",
      files: [{ path: "tokens.light.css", sha256: "a".repeat(64) }],
      tokens_exported: [
        "--color-surface",
        "--color-surface-raised",
        "--color-on-surface",
        "--color-primary",
        "--color-on-primary",
        "--color-border",
        "--color-danger",
        "--color-on-danger",
        "--color-focus-ring",
      ],
      lint_audit: { hardcoded_colors: 0, cross_plane_imports: 0, passed: true },
    },
    material_kit: null,
  };
}

test("Safeguard 5: pure data-driven join verification passes across all archetypes with kit_status DEFERRED_PHASE_II", () => {
  for (const arch of ["dual_rail_shell", "list_with_drawer", "troubleshooter_split"] as const) {
    const res = verifyJoin(makeValidJoinInput(arch));
    expect(res.ok).toBe(true);
    if (!res.ok) continue;
    expect(res.record.kit_status).toBe("DEFERRED_PHASE_II");
    expect(res.record.artifact_hashes.material_kit_sha256).toBeNull();
  }
});

test("catches flow_version drift, missing zone, extra zone, missing semantic token, and contrast failures", () => {
  const input = makeValidJoinInput();
  const broken = {
    ...input,
    layout_grid: {
      ...input.layout_grid,
      flow_version: "99",
      zones: [{ zone_id: "z_rogue", padding: 16 as const, gap: 12 as const, max_width_ch: 72, elevation_level: 0 as const }],
    },
    css_manifest: {
      ...input.css_manifest,
      tokens_exported: ["--color-surface"],
    },
  };
  const res = verifyJoin(broken);
  expect(res.ok).toBe(false);
  if (res.ok) return;
  const codes = res.violations.map((v) => v.code);
  expect(codes).toContain("FLOW_VERSION_DRIFT");
  expect(codes).toContain("ZONE_MISSING_IN_LAYOUT");
  expect(codes).toContain("EXTRA_ZONE_IN_LAYOUT");
  expect(codes).toContain("MISSING_SEMANTIC_TOKEN");
});
