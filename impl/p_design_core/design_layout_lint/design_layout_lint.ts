import type { LivingSpec, Zone } from "../../p_ssot/ssot_axiom_schema/ssot_axiom_schema";
import {
  SPACING_STEPS,
  type LayoutArchetype,
  type LayoutGridSpec,
  type LayoutLintResult,
  type LayoutViolation,
  type SpacingStep,
  type ZoneGeometry,
} from "../../p_ssot/ssot_design_schema/ssot_design_schema";

const MAX_READING_WIDTH_CH = 75;
const SPACING_SET: ReadonlySet<number> = new Set(SPACING_STEPS);

function elevationForZone(zone: Zone, archetype: LayoutArchetype): 0 | 1 | 2 | 3 {
  if (zone.component === "overlay_modal") return 3;
  if (zone.component === "overlay_drawer") return 2;
  if (zone.component === "topbar" || zone.component === "filter_bar" || zone.component === "toolbar") return 1;
  if (archetype === "dual_rail_shell" && zone.component === "sidebar") return 1;
  return 0;
}

function geometryForZone(zone: Zone, archetype: LayoutArchetype): ZoneGeometry {
  const isOverlay = zone.component === "overlay_drawer" || zone.component === "overlay_modal";
  const isNav = zone.component === "sidebar" || zone.component === "topbar";
  const padding: SpacingStep = isOverlay ? 24 : isNav ? 12 : 16;
  const gap: SpacingStep = isOverlay ? 16 : isNav ? 8 : 12;
  const maxWidthCh = isNav ? 36 : isOverlay ? 64 : 72;
  return {
    zone_id: zone.zone_id,
    padding,
    gap,
    max_width_ch: maxWidthCh,
    elevation_level: elevationForZone(zone, archetype),
  };
}

export function proposeLayoutGrid(
  spec: LivingSpec,
  archetype: LayoutArchetype,
  flowVersion = "1",
): LayoutGridSpec {
  const zones: readonly ZoneGeometry[] = spec.spatial.zones.map((z) => geometryForZone(z, archetype));
  return {
    schema_version: "1.0.0",
    page_id: spec.spatial.page_id,
    flow_version: flowVersion,
    layout_archetype: archetype,
    spacing_scale: [...SPACING_STEPS],
    zones,
  };
}

export function lintLayoutGrid(grid: LayoutGridSpec, spec: LivingSpec): LayoutLintResult {
  const violations: LayoutViolation[] = [];

  for (const step of grid.spacing_scale) {
    if (!SPACING_SET.has(step)) {
      violations.push({
        code: "INVALID_SPACING_STEP",
        zone_id: "$scale",
        detail: `spacing_scale contains non-Open-Props step ${String(step)}.`,
      });
    }
  }

  const specZoneIds = new Set(spec.spatial.zones.map((z) => z.zone_id));
  const seenGridZones = new Set<string>();

  for (const zone of grid.zones) {
    if (seenGridZones.has(zone.zone_id)) {
      violations.push({
        code: "DUPLICATE_ZONE_ID",
        zone_id: zone.zone_id,
        detail: `Duplicate zone_id "${zone.zone_id}" in LayoutGridSpec.`,
      });
    }
    seenGridZones.add(zone.zone_id);

    if (!specZoneIds.has(zone.zone_id)) {
      violations.push({
        code: "EXTRA_ZONE_IN_LAYOUT",
        zone_id: zone.zone_id,
        detail: `Layout zone "${zone.zone_id}" does not exist in LivingSpec spatial.zones.`,
      });
    }

    if (!SPACING_SET.has(zone.padding)) {
      violations.push({
        code: "INVALID_SPACING_STEP",
        zone_id: zone.zone_id,
        detail: `Zone "${zone.zone_id}" padding ${String(zone.padding)} is not in [4,8,12,16,24,32,48].`,
      });
    }

    if (!SPACING_SET.has(zone.gap)) {
      violations.push({
        code: "INVALID_SPACING_STEP",
        zone_id: zone.zone_id,
        detail: `Zone "${zone.zone_id}" gap ${String(zone.gap)} is not in [4,8,12,16,24,32,48].`,
      });
    }

    if (!Number.isFinite(zone.max_width_ch) || zone.max_width_ch <= 0 || zone.max_width_ch > MAX_READING_WIDTH_CH) {
      violations.push({
        code: "MAX_WIDTH_EXCEEDED",
        zone_id: zone.zone_id,
        detail: `Zone "${zone.zone_id}" max_width_ch=${String(zone.max_width_ch)} must be in (0, ${MAX_READING_WIDTH_CH}].`,
      });
    }

    if (!Number.isInteger(zone.elevation_level) || zone.elevation_level < 0 || zone.elevation_level > 3) {
      violations.push({
        code: "INVALID_ELEVATION_LEVEL",
        zone_id: zone.zone_id,
        detail: `Zone "${zone.zone_id}" elevation_level=${String(zone.elevation_level)} must be an integer in [0, 3].`,
      });
    }
  }

  for (const specZone of spec.spatial.zones) {
    if (!seenGridZones.has(specZone.zone_id)) {
      violations.push({
        code: "ZONE_MISSING_FROM_LAYOUT",
        zone_id: specZone.zone_id,
        detail: `LivingSpec zone "${specZone.zone_id}" is missing from LayoutGridSpec.`,
      });
    }
  }

  return {
    ok: violations.length === 0,
    violations,
  };
}
