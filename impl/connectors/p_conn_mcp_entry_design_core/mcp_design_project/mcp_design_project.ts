import type {
  CompileCssCall,
  GenerateThemeCall,
  ProposeLayoutCall,
} from "../../../p_ssot/ssot_design_schema/ssot_design_schema";

export function projectGenerateTheme(call: GenerateThemeCall): GenerateThemeCall {
  return {
    design_dir: call.design_dir,
    seed_hex: call.seed_hex,
    theme_id: call.theme_id,
    brand_name: call.brand_name,
  };
}

export function projectProposeLayout(call: ProposeLayoutCall): ProposeLayoutCall {
  return {
    specs_dir: call.specs_dir,
    design_dir: call.design_dir,
    page_id: call.page_id,
    layout_archetype: call.layout_archetype,
  };
}

export function projectCompileCss(call: CompileCssCall): CompileCssCall {
  return {
    design_dir: call.design_dir,
    theme_id: call.theme_id,
    page_id: call.page_id,
  };
}
