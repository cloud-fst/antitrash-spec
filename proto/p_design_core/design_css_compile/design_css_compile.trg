[header]
schema_version = "2.0"
trg_id = "trg_design_css_compile_001"
rg_ref = "proto/p_design_core/design_css_compile/design_css_compile.rg"
site_id = "design_css_compile"
law_rank = 0
lang = "ts"
source_digest = "sha256:af6437fa618c250c5509ab80d2a9c6bfa3faaa0f20ceff08cbf71ad6fe7993ab"

[[edges]]
edge_id = "e001"
caller_symbol = "compileCssBundle"
caller_file = "impl/p_design_core/design_css_compile/design_css_compile.ts"
caller_line = 34
callee_symbol = "ThemeTokenSpec"
callee_site = "ssot_design_schema"
bond_id = "ssot_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 32
target_end_line = 39

[[edges]]
edge_id = "e002"
caller_symbol = "compileCssBundle"
caller_file = "impl/p_design_core/design_css_compile/design_css_compile.ts"
caller_line = 42
callee_symbol = "LayoutGridSpec"
callee_site = "ssot_design_schema"
bond_id = "ssot_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 57
target_end_line = 64

[[edges]]
edge_id = "e003"
caller_symbol = "compileCssBundle"
caller_file = "impl/p_design_core/design_css_compile/design_css_compile.ts"
caller_line = 99
callee_symbol = "CssCompileRequest"
callee_site = "design_core_port"
bond_id = "edge_design_css_compile_to_design_core_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_design_core/design_core_port/design_core_port.ts"
target_start_line = 18
target_end_line = 23

[[edges]]
edge_id = "e004"
caller_symbol = "compileCssBundle"
caller_file = "impl/p_design_core/design_css_compile/design_css_compile.ts"
caller_line = 99
callee_symbol = "CssCompileOutput"
callee_site = "design_core_port"
bond_id = "edge_design_css_compile_to_design_core_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_design_core/design_core_port/design_core_port.ts"
target_start_line = 25
target_end_line = 28

[[edges]]
edge_id = "e005"
caller_symbol = "compileCssBundle"
caller_file = "impl/p_design_core/design_css_compile/design_css_compile.ts"
caller_line = 153
callee_symbol = "CssFileEntry"
callee_site = "ssot_design_schema"
bond_id = "ssot_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 84
target_end_line = 87

[[edges]]
edge_id = "e006"
caller_symbol = "compileCssBundle"
caller_file = "impl/p_design_core/design_css_compile/design_css_compile.ts"
caller_line = 181
callee_symbol = "CssBundleManifestSpec"
callee_site = "ssot_design_schema"
bond_id = "ssot_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 89
target_end_line = 99
