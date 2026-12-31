import {
  compileCss,
  generateTheme,
  proposeLayout,
  readCss,
  readLayout,
  readTheme,
} from "../../../p_design_core/design_plane_compose/design_plane_compose";
import type {
  CompileCssCall,
  CompileCssResult,
  CssReadResult,
  GenerateThemeCall,
  GenerateThemeResult,
  LayoutReadResult,
  ProposeLayoutCall,
  ProposeLayoutResult,
  ThemeReadResult,
} from "../../../p_ssot/ssot_design_schema/ssot_design_schema";
import {
  projectCompileCss,
  projectGenerateTheme,
  projectProposeLayout,
} from "../mcp_design_project/mcp_design_project";

export function forwardGenerateTheme(call: GenerateThemeCall): GenerateThemeResult {
  return generateTheme(projectGenerateTheme(call));
}

export function forwardProposeLayout(call: ProposeLayoutCall): ProposeLayoutResult {
  return proposeLayout(projectProposeLayout(call));
}

export function forwardCompileCss(call: CompileCssCall): Promise<CompileCssResult> {
  return compileCss(projectCompileCss(call));
}

export function forwardReadTheme(designDir: string, themeId: string): ThemeReadResult {
  return readTheme(designDir, themeId);
}

export function forwardReadLayout(designDir: string, pageId: string): LayoutReadResult {
  return readLayout(designDir, pageId);
}

export function forwardReadCss(designDir: string, themeId: string): CssReadResult {
  return readCss(designDir, themeId);
}
