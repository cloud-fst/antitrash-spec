import { forwardReadSpec } from "../../connectors/p_conn_design_core_spec_core/design_core_forward/design_core_forward";
import type {
  CompileCssCall,
  CompileCssResult,
  CssReadResult,
  DesignFailure,
  GenerateThemeCall,
  GenerateThemeResult,
  KitReadResult,
  LayoutReadResult,
  ProposeLayoutCall,
  ProposeLayoutResult,
  ThemeReadResult,
} from "../../p_ssot/ssot_design_schema/ssot_design_schema";
import { compileCssBundle, CssCompileError } from "../design_css_compile/design_css_compile";
import { lintLayoutGrid, proposeLayoutGrid } from "../design_layout_lint/design_layout_lint";
import { createDesignStore, DesignStoreError } from "../design_store_io/design_store_io";
import { DesignThemeError, generateThemePair } from "../design_theme_algebra/design_theme_algebra";

const STORE = createDesignStore();

function toFailure(err: unknown, fallbackCode: string): DesignFailure {
  if (err instanceof DesignThemeError || err instanceof CssCompileError || err instanceof DesignStoreError) {
    return { code: err.code, message: err.message };
  }
  return {
    code: fallbackCode,
    message: err instanceof Error ? err.message : String(err),
  };
}

export function generateTheme(call: GenerateThemeCall): GenerateThemeResult {
  try {
    const theme = generateThemePair(call.seed_hex, call.theme_id, call.brand_name ?? call.theme_id);
    STORE.writeTheme(call.design_dir, theme);
    return { ok: true, theme };
  } catch (err) {
    return { ok: false, error: toFailure(err, "THEME_GENERATION_FAILED") };
  }
}

export function proposeLayout(call: ProposeLayoutCall): ProposeLayoutResult {
  try {
    const page = forwardReadSpec({ store_dir: call.specs_dir, page_id: call.page_id });
    if (!page.ok) {
      return {
        ok: false,
        error: { code: page.code, message: page.message },
      };
    }
    const layout = proposeLayoutGrid(
      page.stored.spec,
      call.layout_archetype,
      String(page.stored.version),
    );
    const lint = lintLayoutGrid(layout, page.stored.spec);
    if (!lint.ok) {
      return {
        ok: false,
        error: {
          code: "LAYOUT_LINT_FAILED",
          message: `Proposed layout failed lint with ${lint.violations.length} violation(s).`,
          detail: JSON.stringify(lint.violations),
        },
      };
    }
    STORE.writeLayout(call.design_dir, layout);
    return { ok: true, layout, lint };
  } catch (err) {
    return { ok: false, error: toFailure(err, "LAYOUT_PROPOSAL_FAILED") };
  }
}

export async function compileCss(call: CompileCssCall): Promise<CompileCssResult> {
  try {
    const theme = STORE.readTheme(call.design_dir, call.theme_id);
    if (!theme) {
      return {
        ok: false,
        error: { code: "THEME_NOT_FOUND", message: `No stored theme found for theme_id "${call.theme_id}".` },
      };
    }
    const layout = call.page_id ? (STORE.readLayout(call.design_dir, call.page_id) ?? undefined) : undefined;
    if (call.page_id && !layout) {
      return {
        ok: false,
        error: { code: "LAYOUT_NOT_FOUND", message: `No stored layout found for page_id "${call.page_id}".` },
      };
    }
    const compiled = await compileCssBundle({ theme, layout });
    STORE.writeCssBundle(call.design_dir, call.theme_id, compiled.manifest, compiled.files);
    return { ok: true, manifest: compiled.manifest };
  } catch (err) {
    return { ok: false, error: toFailure(err, "CSS_COMPILE_FAILED") };
  }
}

export function readTheme(designDir: string, themeId: string): ThemeReadResult {
  try {
    const theme = STORE.readTheme(designDir, themeId);
    if (!theme) {
      return { ok: false, error: { code: "THEME_NOT_FOUND", message: `No stored theme for "${themeId}".` } };
    }
    return { ok: true, theme };
  } catch (err) {
    return { ok: false, error: toFailure(err, "THEME_READ_FAILED") };
  }
}

export function readLayout(designDir: string, pageId: string): LayoutReadResult {
  try {
    const layout = STORE.readLayout(designDir, pageId);
    if (!layout) {
      return { ok: false, error: { code: "LAYOUT_NOT_FOUND", message: `No stored layout for "${pageId}".` } };
    }
    return { ok: true, layout };
  } catch (err) {
    return { ok: false, error: toFailure(err, "LAYOUT_READ_FAILED") };
  }
}

export function readCss(designDir: string, themeId: string): CssReadResult {
  try {
    const manifest = STORE.readCssManifest(designDir, themeId);
    if (!manifest) {
      return { ok: false, error: { code: "CSS_NOT_FOUND", message: `No compiled CSS manifest for "${themeId}".` } };
    }
    return { ok: true, manifest };
  } catch (err) {
    return { ok: false, error: toFailure(err, "CSS_READ_FAILED") };
  }
}

export function readKit(designDir: string, kitVersion: string): KitReadResult {
  try {
    const kit = STORE.readKit(designDir, kitVersion);
    if (!kit) {
      return {
        ok: false,
        error: {
          code: "KIT_NOT_FOUND",
          message: `No MaterialKitSpec stored for kit_version "${kitVersion}" (Phase II witness deferred).`,
        },
      };
    }
    return { ok: true, kit };
  } catch (err) {
    return { ok: false, error: toFailure(err, "KIT_READ_FAILED") };
  }
}
