import {
  argbFromHex,
  Hct,
  hexFromArgb,
  SchemeTonalSpot,
  TonalPalette,
} from "@material/material-color-utilities";
import { converter, formatHex, wcagContrast } from "culori";
import type {
  ThemeMode,
  ThemePairRecord,
  ThemeSemanticRoles,
  ThemeTokenSpec,
} from "../../p_ssot/ssot_design_schema/ssot_design_schema";

const HEX_COLOR_RE = /^#[0-9a-fA-F]{6}$/;
const MIN_TEXT_CONTRAST = 4.5;
const MIN_UI_CONTRAST = 3.0;
const MAX_CONVERGE_STEPS = 40;
const toOklch = converter("oklch");

export class DesignThemeError extends Error {
  constructor(
    readonly code: string,
    message: string,
  ) {
    super(message);
    this.name = "DesignThemeError";
  }
}

function normalizeHex(raw: string): string {
  const trimmed = raw.trim();
  if (!HEX_COLOR_RE.test(trimmed)) {
    throw new DesignThemeError("INVALID_SEED_HEX", `seed_hex must match #RRGGBB; got "${raw}".`);
  }
  return trimmed.toLowerCase();
}

function contrastRatio(fgHex: string, bgHex: string): number {
  const ratio = wcagContrast(fgHex, bgHex);
  return Number.isFinite(ratio) ? ratio : 0;
}

function enforceContrast(
  fgHex: string,
  bgHex: string,
  targetRatio: number,
  preferLighter: boolean,
): string {
  if (contrastRatio(fgHex, bgHex) >= targetRatio) {
    return fgHex.toLowerCase();
  }
  const base = toOklch(fgHex);
  if (!base) {
    throw new DesignThemeError("COLOR_PARSE_FAILED", `Unable to convert color ${fgHex} to OKLCH.`);
  }

  let bestHex = fgHex.toLowerCase();
  let bestRatio = contrastRatio(bestHex, bgHex);
  const startL = typeof base.l === "number" ? base.l : 0.5;
  const baseC = typeof base.c === "number" ? base.c : 0;
  const baseH = typeof base.h === "number" ? base.h : 0;

  const directions: readonly boolean[] = [preferLighter, !preferLighter];
  for (const goLighter of directions) {
    for (let step = 1; step <= MAX_CONVERGE_STEPS; step++) {
      const t = step / MAX_CONVERGE_STEPS;
      const nextL = goLighter
        ? startL + (1 - startL) * t
        : startL * (1 - t);
      const nextC = baseC * (1 - t * 0.5);
      const candidate = formatHex({ mode: "oklch", l: Math.max(0, Math.min(1, nextL)), c: Math.max(0, nextC), h: baseH });
      if (!candidate) continue;
      const r = contrastRatio(candidate, bgHex);
      if (r > bestRatio) {
        bestRatio = r;
        bestHex = candidate.toLowerCase();
      }
      if (r >= targetRatio) {
        return candidate.toLowerCase();
      }
    }
  }

  // Final deterministic pure monochrome fallback check if chromatic walk did not hit target.
  for (const extreme of preferLighter ? ["#ffffff", "#000000"] : ["#000000", "#ffffff"]) {
    if (contrastRatio(extreme, bgHex) >= targetRatio) {
      return extreme;
    }
  }

  throw new DesignThemeError(
    "WCAG_CONTRAST_UNREACHABLE",
    `Could not converge contrast >= ${targetRatio} for ${fgHex} on ${bgHex} (best=${bestRatio.toFixed(2)}).`,
  );
}

function buildModeSpec(seedHex: string, themeId: string, mode: ThemeMode): ThemeTokenSpec {
  const isDark = mode === "dark";
  const sourceArgb = argbFromHex(seedHex);
  const sourceHct = Hct.fromInt(sourceArgb);
  const scheme = new SchemeTonalSpot(sourceHct, isDark, 0.0);
  const errorPalette = TonalPalette.fromHueAndChroma(25, 84);

  const surface = hexFromArgb(scheme.neutralPalette.tone(isDark ? 10 : 98)).toLowerCase();
  const surfaceRaised = hexFromArgb(scheme.neutralPalette.tone(isDark ? 16 : 94)).toLowerCase();
  const rawOnSurface = hexFromArgb(scheme.neutralPalette.tone(isDark ? 92 : 12)).toLowerCase();
  const rawPrimary = hexFromArgb(scheme.primaryPalette.tone(isDark ? 76 : 40)).toLowerCase();
  const rawOnPrimary = hexFromArgb(scheme.primaryPalette.tone(isDark ? 12 : 100)).toLowerCase();
  const rawBorder = hexFromArgb(scheme.neutralVariantPalette.tone(isDark ? 60 : 45)).toLowerCase();
  const rawDanger = hexFromArgb(errorPalette.tone(isDark ? 75 : 42)).toLowerCase();
  const rawOnDanger = hexFromArgb(errorPalette.tone(isDark ? 12 : 100)).toLowerCase();
  const rawFocusRing = hexFromArgb(scheme.primaryPalette.tone(isDark ? 80 : 35)).toLowerCase();

  const onSurface = enforceContrast(rawOnSurface, surfaceRaised, MIN_TEXT_CONTRAST, isDark);
  const onSurfaceBaseChecked = enforceContrast(onSurface, surface, MIN_TEXT_CONTRAST, isDark);
  const primary = enforceContrast(rawPrimary, surface, MIN_UI_CONTRAST, isDark);
  const onPrimary = enforceContrast(rawOnPrimary, primary, MIN_TEXT_CONTRAST, !isDark);
  const border = enforceContrast(rawBorder, surface, MIN_UI_CONTRAST, isDark);
  const danger = enforceContrast(rawDanger, surface, MIN_UI_CONTRAST, isDark);
  const onDanger = enforceContrast(rawOnDanger, danger, MIN_TEXT_CONTRAST, !isDark);
  const focusRing = enforceContrast(rawFocusRing, surface, MIN_UI_CONTRAST, isDark);

  const semanticRoles: ThemeSemanticRoles = {
    surface,
    surface_raised: surfaceRaised,
    on_surface: onSurfaceBaseChecked,
    primary,
    on_primary: onPrimary,
    border,
    danger,
    on_danger: onDanger,
    focus_ring: focusRing,
  };

  const textRatios = [
    contrastRatio(semanticRoles.on_surface, semanticRoles.surface),
    contrastRatio(semanticRoles.on_surface, semanticRoles.surface_raised),
    contrastRatio(semanticRoles.on_primary, semanticRoles.primary),
    contrastRatio(semanticRoles.on_danger, semanticRoles.danger),
  ];
  const uiRatios = [
    contrastRatio(semanticRoles.primary, semanticRoles.surface),
    contrastRatio(semanticRoles.border, semanticRoles.surface),
    contrastRatio(semanticRoles.focus_ring, semanticRoles.surface),
    contrastRatio(semanticRoles.danger, semanticRoles.surface),
  ];

  const minText = Number(Math.min(...textRatios).toFixed(2));
  const minUi = Number(Math.min(...uiRatios).toFixed(2));
  const passed = minText >= MIN_TEXT_CONTRAST && minUi >= MIN_UI_CONTRAST;

  if (!passed) {
    throw new DesignThemeError(
      "WCAG_AUDIT_FAILED",
      `Mode ${mode} failed WCAG AA audit: min_text=${minText}, min_ui=${minUi}.`,
    );
  }

  return {
    schema_version: "1.0.0",
    theme_id: themeId,
    seed_hex: seedHex,
    mode,
    semantic_roles: semanticRoles,
    contrast_audit: {
      min_text_ratio: minText,
      min_ui_ratio: minUi,
      passed: true,
    },
  };
}

export function generateThemePair(
  seedHex: string,
  themeId: string,
  brandName: string,
): ThemePairRecord {
  const normalizedSeed = normalizeHex(seedHex);
  const trimmedId = themeId.trim();
  if (trimmedId.length === 0) {
    throw new DesignThemeError("INVALID_THEME_ID", "theme_id must be non-empty.");
  }
  const light = buildModeSpec(normalizedSeed, trimmedId, "light");
  const dark = buildModeSpec(normalizedSeed, trimmedId, "dark");
  return {
    theme_id: trimmedId,
    brand_name: brandName.trim() || trimmedId,
    seed_hex: normalizedSeed,
    light,
    dark,
  };
}
