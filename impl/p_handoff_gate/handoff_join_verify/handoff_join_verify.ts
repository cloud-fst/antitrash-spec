import { createHash } from "node:crypto";
import { DISCRETE_STATES } from "../../p_ssot/ssot_axiom_schema/ssot_axiom_schema";
import { SPACING_STEPS } from "../../p_ssot/ssot_design_schema/ssot_design_schema";
import type {
  JoinArtifactHashes,
  JoinVerifyRecord,
  JoinVerifyResult,
  JoinViolation,
} from "../../p_ssot/ssot_handoff_contract/ssot_handoff_contract";
import type { JoinVerifyInput } from "../handoff_gate_port/handoff_gate_port";

const SPACING_SET: ReadonlySet<number> = new Set(SPACING_STEPS);
const MAX_READING_WIDTH_CH = 75;

function sha256Json(value: unknown): string {
  return createHash("sha256").update(JSON.stringify(value), "utf8").digest("hex");
}

function expectedCssVarForRole(roleName: string): string {
  return `--color-${roleName.replace(/_/g, "-")}`;
}

/**
 * Pure data-driven cross-track join verifier.
 * Zero hardcoded layout_archetype branching: all checks derive from schema sets and numeric bounds.
 */
export function verifyJoin(input: JoinVerifyInput): JoinVerifyResult {
  const violations: JoinViolation[] = [];
  const { page_id, flow_version, flow_spec, theme, layout_grid, css_manifest, material_kit } = input;

  if (flow_spec.spatial.page_id !== page_id) {
    violations.push({
      code: "PAGE_ID_MISMATCH",
      path: "$.flow_spec.spatial.page_id",
      detail: `LivingSpec page_id "${flow_spec.spatial.page_id}" != requested "${page_id}".`,
    });
  }
  if (layout_grid.page_id !== page_id) {
    violations.push({
      code: "PAGE_ID_MISMATCH",
      path: "$.layout_grid.page_id",
      detail: `LayoutGridSpec page_id "${layout_grid.page_id}" != requested "${page_id}".`,
    });
  }
  if (layout_grid.flow_version !== flow_version) {
    violations.push({
      code: "FLOW_VERSION_DRIFT",
      path: "$.layout_grid.flow_version",
      detail: `LayoutGridSpec targets flow_version "${layout_grid.flow_version}", but committed LivingSpec is "${flow_version}".`,
    });
  }

  // 1:1 zone_id bijection & purely numeric geometry bounds.
  const specZoneIds = new Set(flow_spec.spatial.zones.map((z) => z.zone_id));
  const layoutZoneIds = new Set<string>();
  for (const z of layout_grid.zones) {
    layoutZoneIds.add(z.zone_id);
    if (!specZoneIds.has(z.zone_id)) {
      violations.push({
        code: "EXTRA_ZONE_IN_LAYOUT",
        path: `$.layout_grid.zones[${z.zone_id}]`,
        detail: `Layout zone "${z.zone_id}" does not exist in LivingSpec spatial.zones.`,
      });
    }
    if (!SPACING_SET.has(z.padding) || !SPACING_SET.has(z.gap)) {
      violations.push({
        code: "INVALID_SPACING_STEP",
        path: `$.layout_grid.zones[${z.zone_id}]`,
        detail: `Zone "${z.zone_id}" spacing (padding=${z.padding}, gap=${z.gap}) violates Open Props ladder.`,
      });
    }
    if (!Number.isFinite(z.max_width_ch) || z.max_width_ch <= 0 || z.max_width_ch > MAX_READING_WIDTH_CH) {
      violations.push({
        code: "MAX_WIDTH_EXCEEDED",
        path: `$.layout_grid.zones[${z.zone_id}].max_width_ch`,
        detail: `Zone "${z.zone_id}" max_width_ch=${z.max_width_ch} exceeds ${MAX_READING_WIDTH_CH}ch.`,
      });
    }
    if (!Number.isInteger(z.elevation_level) || z.elevation_level < 0 || z.elevation_level > 3) {
      violations.push({
        code: "ELEVATION_OUT_OF_RANGE",
        path: `$.layout_grid.zones[${z.zone_id}].elevation_level`,
        detail: `Zone "${z.zone_id}" elevation_level=${z.elevation_level} outside [0, 3].`,
      });
    }
  }
  for (const specZone of flow_spec.spatial.zones) {
    if (!layoutZoneIds.has(specZone.zone_id)) {
      violations.push({
        code: "ZONE_MISSING_IN_LAYOUT",
        path: `$.flow_spec.spatial.zones[${specZone.zone_id}]`,
        detail: `LivingSpec zone "${specZone.zone_id}" is missing from LayoutGridSpec.`,
      });
    }
  }

  // Five discrete state coverage parity per spatial zone.
  const stateByZone = new Map(flow_spec.discrete_states.zones.map((z) => [z.zone_id, z.states]));
  for (const specZone of flow_spec.spatial.zones) {
    const zoneStates = stateByZone.get(specZone.zone_id);
    if (!zoneStates) {
      violations.push({
        code: "STATE_COVERAGE_INCOMPLETE",
        path: `$.flow_spec.discrete_states.zones[${specZone.zone_id}]`,
        detail: `Zone "${specZone.zone_id}" is missing discrete_states coverage.`,
      });
      continue;
    }
    for (const reqState of DISCRETE_STATES) {
      if (!zoneStates[reqState]) {
        violations.push({
          code: "STATE_COVERAGE_INCOMPLETE",
          path: `$.flow_spec.discrete_states.zones[${specZone.zone_id}].states.${reqState}`,
          detail: `Required discrete state "${reqState}" is missing for zone "${specZone.zone_id}".`,
        });
      }
    }
  }

  // Theme contrast proof parity.
  for (const modeSpec of [theme.light, theme.dark]) {
    const audit = modeSpec.contrast_audit;
    if (!audit.passed || audit.min_text_ratio < 4.5 || audit.min_ui_ratio < 3.0) {
      violations.push({
        code: "CONTRAST_AUDIT_FAILED",
        path: `$.theme.${modeSpec.mode}.contrast_audit`,
        detail: `Theme mode "${modeSpec.mode}" failed WCAG AA (text=${audit.min_text_ratio}, ui=${audit.min_ui_ratio}).`,
      });
    }
  }

  // CSS manifest lint parity and semantic role token coverage.
  if (
    !css_manifest.lint_audit.passed ||
    css_manifest.lint_audit.hardcoded_colors !== 0 ||
    css_manifest.lint_audit.cross_plane_imports !== 0
  ) {
    violations.push({
      code: "CSS_LINT_FAILED",
      path: "$.css_manifest.lint_audit",
      detail: `CSS manifest failed post-lint (hardcoded=${css_manifest.lint_audit.hardcoded_colors}, cross_plane=${css_manifest.lint_audit.cross_plane_imports}).`,
    });
  }

  const exportedTokens = new Set(css_manifest.tokens_exported);
  const roleKeys = new Set([
    ...Object.keys(theme.light.semantic_roles),
    ...Object.keys(theme.dark.semantic_roles),
  ]);
  for (const role of roleKeys) {
    const cssVar = expectedCssVarForRole(role);
    if (!exportedTokens.has(cssVar)) {
      violations.push({
        code: "MISSING_SEMANTIC_TOKEN",
        path: `$.css_manifest.tokens_exported[${cssVar}]`,
        detail: `Semantic color role "${role}" (${cssVar}) is missing from compiled CSS tokens_exported.`,
      });
    }
  }

  // Optional MaterialKitSpec verification (Phase II witness; deferred when absent).
  if (material_kit !== null) {
    if (material_kit.theme_id !== theme.theme_id) {
      violations.push({
        code: "KIT_THEME_MISMATCH",
        path: "$.material_kit.theme_id",
        detail: `MaterialKitSpec theme_id "${material_kit.theme_id}" != "${theme.theme_id}".`,
      });
    }
    if (!material_kit.witness_passed) {
      violations.push({
        code: "KIT_WITNESS_FAILED",
        path: "$.material_kit.witness_passed",
        detail: `MaterialKitSpec "${material_kit.kit_version}" did not pass visual witness.`,
      });
    }
    for (const comp of material_kit.components) {
      if (comp.axe_critical_count > 0) {
        violations.push({
          code: "KIT_WITNESS_FAILED",
          path: `$.material_kit.components[${comp.component_id}]`,
          detail: `Component "${comp.component_id}" has ${comp.axe_critical_count} critical axe violation(s).`,
        });
      }
    }
  }

  if (violations.length > 0) {
    return {
      ok: false,
      violations,
    };
  }

  const hashes: JoinArtifactHashes = {
    flow_spec_sha256: sha256Json(flow_spec),
    theme_light_sha256: sha256Json(theme.light),
    theme_dark_sha256: sha256Json(theme.dark),
    layout_grid_sha256: sha256Json(layout_grid),
    css_manifest_sha256: sha256Json(css_manifest),
    material_kit_sha256: material_kit ? sha256Json(material_kit) : null,
  };
  const joinId = `join_${sha256Json({ page_id, flow_version, theme_id: theme.theme_id, hashes }).slice(0, 16)}`;

  const record: JoinVerifyRecord = {
    join_id: joinId,
    page_id,
    flow_version,
    theme_id: theme.theme_id,
    kit_status: material_kit ? "VERIFIED" : "DEFERRED_PHASE_II",
    verified_at: input.verified_at ?? "1970-01-01T00:00:00.000Z",
    artifact_hashes: hashes,
  };

  return {
    ok: true,
    record,
    violations: [],
  };
}
