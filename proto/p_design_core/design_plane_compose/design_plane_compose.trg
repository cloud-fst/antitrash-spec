[header]
schema_version = "2.0"
trg_id = "trg_design_plane_compose_001"
rg_ref = "proto/p_design_core/design_plane_compose/design_plane_compose.rg"
site_id = "design_plane_compose"
law_rank = 0
lang = "ts"
source_digest = "sha256:d89f8edd22731566c318655149e8a0ffec51b9ae9694ea558f3bc42dc5042843"

[[edges]]
edge_id = "e001"
caller_symbol = "generateTheme"
caller_file = "impl/p_design_core/design_plane_compose/design_plane_compose.ts"
caller_line = 20
callee_symbol = "createDesignStore"
callee_site = "design_store_io"
bond_id = "edge_design_plane_compose_to_design_store_io"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_design_core/design_store_io/design_store_io.ts"
target_start_line = 54
target_end_line = 106

[[edges]]
edge_id = "e002"
caller_symbol = "generateTheme"
caller_file = "impl/p_design_core/design_plane_compose/design_plane_compose.ts"
caller_line = 22
callee_symbol = "DesignFailure"
callee_site = "ssot_design_schema"
bond_id = "ssot_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 117
target_end_line = 121

[[edges]]
edge_id = "e003"
caller_symbol = "generateTheme"
caller_file = "impl/p_design_core/design_plane_compose/design_plane_compose.ts"
caller_line = 23
callee_symbol = "DesignThemeError"
callee_site = "design_theme_algebra"
bond_id = "edge_design_plane_compose_to_design_theme_algebra"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_design_core/design_theme_algebra/design_theme_algebra.ts"
target_start_line = 22
target_end_line = 30

[[edges]]
edge_id = "e004"
caller_symbol = "generateTheme"
caller_file = "impl/p_design_core/design_plane_compose/design_plane_compose.ts"
caller_line = 23
callee_symbol = "CssCompileError"
callee_site = "design_css_compile"
bond_id = "edge_design_plane_compose_to_design_css_compile"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_design_core/design_css_compile/design_css_compile.ts"
target_start_line = 20
target_end_line = 28

[[edges]]
edge_id = "e005"
caller_symbol = "generateTheme"
caller_file = "impl/p_design_core/design_plane_compose/design_plane_compose.ts"
caller_line = 23
callee_symbol = "DesignStoreError"
callee_site = "design_store_io"
bond_id = "edge_design_plane_compose_to_design_store_io"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_design_core/design_store_io/design_store_io.ts"
target_start_line = 13
target_end_line = 21

[[edges]]
edge_id = "e006"
caller_symbol = "generateTheme"
caller_file = "impl/p_design_core/design_plane_compose/design_plane_compose.ts"
caller_line = 32
callee_symbol = "GenerateThemeCall"
callee_site = "ssot_design_schema"
bond_id = "ssot_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 123
target_end_line = 128

[[edges]]
edge_id = "e007"
caller_symbol = "generateTheme"
caller_file = "impl/p_design_core/design_plane_compose/design_plane_compose.ts"
caller_line = 32
callee_symbol = "GenerateThemeResult"
callee_site = "ssot_design_schema"
bond_id = "ssot_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 143
target_end_line = 145

[[edges]]
edge_id = "e008"
caller_symbol = "generateTheme"
caller_file = "impl/p_design_core/design_plane_compose/design_plane_compose.ts"
caller_line = 34
callee_symbol = "generateThemePair"
callee_site = "design_theme_algebra"
bond_id = "edge_design_plane_compose_to_design_theme_algebra"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_design_core/design_theme_algebra/design_theme_algebra.ts"
target_start_line = 175
target_end_line = 194

[[edges]]
edge_id = "e009"
caller_symbol = "proposeLayout"
caller_file = "impl/p_design_core/design_plane_compose/design_plane_compose.ts"
caller_line = 42
callee_symbol = "ProposeLayoutCall"
callee_site = "ssot_design_schema"
bond_id = "ssot_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 130
target_end_line = 135

[[edges]]
edge_id = "e010"
caller_symbol = "proposeLayout"
caller_file = "impl/p_design_core/design_plane_compose/design_plane_compose.ts"
caller_line = 42
callee_symbol = "ProposeLayoutResult"
callee_site = "ssot_design_schema"
bond_id = "ssot_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 147
target_end_line = 153

[[edges]]
edge_id = "e011"
caller_symbol = "proposeLayout"
caller_file = "impl/p_design_core/design_plane_compose/design_plane_compose.ts"
caller_line = 44
callee_symbol = "forwardReadSpec"
callee_site = "design_core_forward"
bond_id = "@P_conn_design_core_spec_core"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/connectors/p_conn_design_core_spec_core/design_core_forward/design_core_forward.ts"
target_start_line = 5
target_end_line = 7

[[edges]]
edge_id = "e012"
caller_symbol = "proposeLayout"
caller_file = "impl/p_design_core/design_plane_compose/design_plane_compose.ts"
caller_line = 51
callee_symbol = "proposeLayoutGrid"
callee_site = "design_layout_lint"
bond_id = "edge_design_plane_compose_to_design_layout_lint"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_design_core/design_layout_lint/design_layout_lint.ts"
target_start_line = 38
target_end_line = 52

[[edges]]
edge_id = "e013"
caller_symbol = "proposeLayout"
caller_file = "impl/p_design_core/design_plane_compose/design_plane_compose.ts"
caller_line = 56
callee_symbol = "lintLayoutGrid"
callee_site = "design_layout_lint"
bond_id = "edge_design_plane_compose_to_design_layout_lint"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_design_core/design_layout_lint/design_layout_lint.ts"
target_start_line = 54
target_end_line = 135

[[edges]]
edge_id = "e014"
caller_symbol = "compileCss"
caller_file = "impl/p_design_core/design_plane_compose/design_plane_compose.ts"
caller_line = 74
callee_symbol = "CompileCssCall"
callee_site = "ssot_design_schema"
bond_id = "ssot_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 137
target_end_line = 141

[[edges]]
edge_id = "e015"
caller_symbol = "compileCss"
caller_file = "impl/p_design_core/design_plane_compose/design_plane_compose.ts"
caller_line = 74
callee_symbol = "CompileCssResult"
callee_site = "ssot_design_schema"
bond_id = "ssot_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 155
target_end_line = 157

[[edges]]
edge_id = "e016"
caller_symbol = "compileCss"
caller_file = "impl/p_design_core/design_plane_compose/design_plane_compose.ts"
caller_line = 90
callee_symbol = "compileCssBundle"
callee_site = "design_css_compile"
bond_id = "edge_design_plane_compose_to_design_css_compile"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_design_core/design_css_compile/design_css_compile.ts"
target_start_line = 99
target_end_line = 200

[[edges]]
edge_id = "e017"
caller_symbol = "readTheme"
caller_file = "impl/p_design_core/design_plane_compose/design_plane_compose.ts"
caller_line = 98
callee_symbol = "ThemeReadResult"
callee_site = "ssot_design_schema"
bond_id = "ssot_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 159
target_end_line = 161

[[edges]]
edge_id = "e018"
caller_symbol = "readLayout"
caller_file = "impl/p_design_core/design_plane_compose/design_plane_compose.ts"
caller_line = 110
callee_symbol = "LayoutReadResult"
callee_site = "ssot_design_schema"
bond_id = "ssot_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 163
target_end_line = 165

[[edges]]
edge_id = "e019"
caller_symbol = "readCss"
caller_file = "impl/p_design_core/design_plane_compose/design_plane_compose.ts"
caller_line = 122
callee_symbol = "CssReadResult"
callee_site = "ssot_design_schema"
bond_id = "ssot_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 167
target_end_line = 169

[[edges]]
edge_id = "e020"
caller_symbol = "readKit"
caller_file = "impl/p_design_core/design_plane_compose/design_plane_compose.ts"
caller_line = 134
callee_symbol = "KitReadResult"
callee_site = "ssot_design_schema"
bond_id = "ssot_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 171
target_end_line = 173
