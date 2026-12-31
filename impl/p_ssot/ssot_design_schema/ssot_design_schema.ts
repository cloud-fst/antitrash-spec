export const SPACING_STEPS = [4, 8, 12, 16, 24, 32, 48] as const;
export type SpacingStep = (typeof SPACING_STEPS)[number];

export const LAYOUT_ARCHETYPES = [
  "dual_rail_shell",
  "list_with_drawer",
  "troubleshooter_split",
] as const;
export type LayoutArchetype = (typeof LAYOUT_ARCHETYPES)[number];

export const THEME_MODES = ["light", "dark"] as const;
export type ThemeMode = (typeof THEME_MODES)[number];

export interface ThemeSemanticRoles {
  readonly surface: string;
  readonly surface_raised: string;
  readonly on_surface: string;
  readonly primary: string;
  readonly on_primary: string;
  readonly border: string;
  readonly danger: string;
  readonly on_danger: string;
  readonly focus_ring: string;
}

export interface ThemeContrastAudit {
  readonly min_text_ratio: number;
  readonly min_ui_ratio: number;
  readonly passed: boolean;
}

export interface ThemeTokenSpec {
  readonly schema_version: "1.0.0";
  readonly theme_id: string;
  readonly seed_hex: string;
  readonly mode: ThemeMode;
  readonly semantic_roles: ThemeSemanticRoles;
  readonly contrast_audit: ThemeContrastAudit;
}

export interface ThemePairRecord {
  readonly theme_id: string;
  readonly brand_name: string;
  readonly seed_hex: string;
  readonly light: ThemeTokenSpec;
  readonly dark: ThemeTokenSpec;
}

export interface ZoneGeometry {
  readonly zone_id: string;
  readonly padding: SpacingStep;
  readonly gap: SpacingStep;
  readonly max_width_ch: number;
  readonly elevation_level: 0 | 1 | 2 | 3;
}

export interface LayoutGridSpec {
  readonly schema_version: "1.0.0";
  readonly page_id: string;
  readonly flow_version: string;
  readonly layout_archetype: LayoutArchetype;
  readonly spacing_scale: readonly SpacingStep[];
  readonly zones: readonly ZoneGeometry[];
}

export interface LayoutViolation {
  readonly code:
    | "INVALID_SPACING_STEP"
    | "MAX_WIDTH_EXCEEDED"
    | "INVALID_ELEVATION_LEVEL"
    | "ZONE_MISSING_FROM_LAYOUT"
    | "EXTRA_ZONE_IN_LAYOUT"
    | "DUPLICATE_ZONE_ID"
    | "FLOW_VERSION_MISMATCH";
  readonly zone_id: string;
  readonly detail: string;
}

export interface LayoutLintResult {
  readonly ok: boolean;
  readonly violations: readonly LayoutViolation[];
}

export interface CssFileEntry {
  readonly path: string;
  readonly sha256: string;
}

export interface CssBundleManifestSpec {
  readonly schema_version: "1.0.0";
  readonly theme_id: string;
  readonly files: readonly CssFileEntry[];
  readonly tokens_exported: readonly string[];
  readonly lint_audit: {
    readonly hardcoded_colors: number;
    readonly cross_plane_imports: number;
    readonly passed: boolean;
  };
}

export interface MaterialComponentSpec {
  readonly component_id: string;
  readonly variant_count: number;
  readonly states_verified: readonly string[];
  readonly axe_critical_count: number;
  readonly screenshot_sha256: string;
}

export interface MaterialKitSpec {
  readonly schema_version: "1.0.0";
  readonly kit_version: string;
  readonly theme_id: string;
  readonly components: readonly MaterialComponentSpec[];
  readonly witness_passed: boolean;
}

export interface DesignFailure {
  readonly code: string;
  readonly message: string;
  readonly detail?: string;
}

export interface GenerateThemeCall {
  readonly design_dir: string;
  readonly seed_hex: string;
  readonly theme_id: string;
  readonly brand_name?: string;
}

export interface ProposeLayoutCall {
  readonly specs_dir: string;
  readonly design_dir: string;
  readonly page_id: string;
  readonly layout_archetype: LayoutArchetype;
}

export interface CompileCssCall {
  readonly design_dir: string;
  readonly theme_id: string;
  readonly page_id?: string;
}

export type GenerateThemeResult =
  | { readonly ok: true; readonly theme: ThemePairRecord }
  | { readonly ok: false; readonly error: DesignFailure };

export type ProposeLayoutResult =
  | {
      readonly ok: true;
      readonly layout: LayoutGridSpec;
      readonly lint: LayoutLintResult;
    }
  | { readonly ok: false; readonly error: DesignFailure };

export type CompileCssResult =
  | { readonly ok: true; readonly manifest: CssBundleManifestSpec }
  | { readonly ok: false; readonly error: DesignFailure };

export type ThemeReadResult =
  | { readonly ok: true; readonly theme: ThemePairRecord }
  | { readonly ok: false; readonly error: DesignFailure };

export type LayoutReadResult =
  | { readonly ok: true; readonly layout: LayoutGridSpec }
  | { readonly ok: false; readonly error: DesignFailure };

export type CssReadResult =
  | { readonly ok: true; readonly manifest: CssBundleManifestSpec }
  | { readonly ok: false; readonly error: DesignFailure };

export type KitReadResult =
  | { readonly ok: true; readonly kit: MaterialKitSpec }
  | { readonly ok: false; readonly error: DesignFailure };
