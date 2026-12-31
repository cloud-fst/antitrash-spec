import type {
  CompileCssCall,
  CompileCssResult,
  CssBundleManifestSpec,
  CssReadResult,
  GenerateThemeCall,
  GenerateThemeResult,
  KitReadResult,
  LayoutGridSpec,
  LayoutReadResult,
  MaterialKitSpec,
  ProposeLayoutCall,
  ProposeLayoutResult,
  ThemePairRecord,
  ThemeReadResult,
} from "../../p_ssot/ssot_design_schema/ssot_design_schema";

export interface CssCompileRequest {
  readonly theme: ThemePairRecord;
  readonly layout?: LayoutGridSpec;
  readonly timeout_ms?: number;
  readonly worker_script_override?: string;
}

export interface CssCompileOutput {
  readonly manifest: CssBundleManifestSpec;
  readonly files: Readonly<Record<string, string>>;
}

export interface DesignStore {
  readonly writeTheme: (designDir: string, theme: ThemePairRecord) => void;
  readonly readTheme: (designDir: string, themeId: string) => ThemePairRecord | null;
  readonly writeLayout: (designDir: string, layout: LayoutGridSpec) => void;
  readonly readLayout: (designDir: string, pageId: string) => LayoutGridSpec | null;
  readonly writeCssBundle: (
    designDir: string,
    themeId: string,
    manifest: CssBundleManifestSpec,
    files: Readonly<Record<string, string>>,
  ) => void;
  readonly readCssManifest: (designDir: string, themeId: string) => CssBundleManifestSpec | null;
  readonly readKit: (designDir: string, kitVersion: string) => MaterialKitSpec | null;
}

export interface DesignCoreFacade {
  readonly generateTheme: (call: GenerateThemeCall) => GenerateThemeResult;
  readonly proposeLayout: (call: ProposeLayoutCall) => ProposeLayoutResult;
  readonly compileCss: (call: CompileCssCall) => Promise<CompileCssResult>;
  readonly readTheme: (designDir: string, themeId: string) => ThemeReadResult;
  readonly readLayout: (designDir: string, pageId: string) => LayoutReadResult;
  readonly readCss: (designDir: string, themeId: string) => CssReadResult;
  readonly readKit: (designDir: string, kitVersion: string) => KitReadResult;
}
