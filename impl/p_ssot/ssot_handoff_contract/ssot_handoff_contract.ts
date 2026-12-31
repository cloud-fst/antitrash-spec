import type { LivingSpec } from "../ssot_axiom_schema/ssot_axiom_schema";
import type {
  CssBundleManifestSpec,
  LayoutGridSpec,
  MaterialKitSpec,
  ThemeTokenSpec,
} from "../ssot_design_schema/ssot_design_schema";
import type { Failure } from "../ssot_mcp_contract/ssot_mcp_contract";

export const JOIN_VIOLATION_CODES = [
  "PAGE_ID_MISMATCH",
  "FLOW_VERSION_DRIFT",
  "ZONE_MISSING_IN_LAYOUT",
  "EXTRA_ZONE_IN_LAYOUT",
  "ELEVATION_OUT_OF_RANGE",
  "MAX_WIDTH_EXCEEDED",
  "INVALID_SPACING_STEP",
  "STATE_COVERAGE_INCOMPLETE",
  "CONTRAST_AUDIT_FAILED",
  "CSS_LINT_FAILED",
  "MISSING_SEMANTIC_TOKEN",
  "KIT_WITNESS_FAILED",
  "KIT_THEME_MISMATCH",
  "ARTIFACT_NOT_FOUND",
] as const;
export type JoinViolationCode = (typeof JOIN_VIOLATION_CODES)[number];

export interface JoinViolation {
  readonly code: JoinViolationCode;
  readonly path: string;
  readonly detail: string;
}

export interface JoinVerifyCall {
  readonly specs_dir: string;
  readonly design_dir: string;
  readonly handoff_dir: string;
  readonly page_id: string;
  readonly theme_id: string;
  readonly kit_version?: string;
}

export interface JoinArtifactHashes {
  readonly flow_spec_sha256: string;
  readonly theme_light_sha256: string;
  readonly theme_dark_sha256: string;
  readonly layout_grid_sha256: string;
  readonly css_manifest_sha256: string;
  readonly material_kit_sha256: string | null;
}

export interface JoinVerifyRecord {
  readonly join_id: string;
  readonly page_id: string;
  readonly flow_version: string;
  readonly theme_id: string;
  readonly kit_status: "VERIFIED" | "DEFERRED_PHASE_II";
  readonly verified_at: string;
  readonly artifact_hashes: JoinArtifactHashes;
}

export type JoinVerifyResult =
  | {
      readonly ok: true;
      readonly record: JoinVerifyRecord;
      readonly violations: readonly [];
    }
  | {
      readonly ok: false;
      readonly violations: readonly JoinViolation[];
      readonly error?: Failure;
    };

export interface FrontendHandoffBundle {
  readonly schema_version: "1.0.0";
  readonly page_id: string;
  readonly bundle_version: string;
  readonly flow_spec: LivingSpec;
  readonly theme_light: ThemeTokenSpec;
  readonly theme_dark: ThemeTokenSpec;
  readonly layout_grid: LayoutGridSpec;
  readonly css_manifest: CssBundleManifestSpec;
  readonly material_kit: MaterialKitSpec;
  readonly join_verified: true;
  readonly human_signoff_ref: string;
}

export interface HandoffReadCall {
  readonly handoff_dir: string;
  readonly page_id: string;
  readonly version: string;
}

export type HandoffReadResult =
  | { readonly ok: true; readonly bundle: FrontendHandoffBundle }
  | { readonly ok: false; readonly error: Failure };
