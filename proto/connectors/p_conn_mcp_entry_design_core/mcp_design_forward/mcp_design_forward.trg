[header]
schema_version = "2.0"
trg_id = "trg_mcp_design_forward_001"
rg_ref = "proto/connectors/p_conn_mcp_entry_design_core/mcp_design_forward/mcp_design_forward.rg"
site_id = "mcp_design_forward"
law_rank = 0
lang = "ts"
source_digest = "sha256:648fac4e00f160aea34b3e437863f29b113908678c27c31ce56d019c7a00ec6f"

[[edges]]
edge_id = "e001"
caller_symbol = "forwardGenerateTheme"
caller_file = "impl/connectors/p_conn_mcp_entry_design_core/mcp_design_forward/mcp_design_forward.ts"
caller_line = 26
callee_symbol = "GenerateThemeCall"
callee_site = "ssot_design_schema"
bond_id = "ssot_conn_mcp_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 123
target_end_line = 128

[[edges]]
edge_id = "e002"
caller_symbol = "forwardGenerateTheme"
caller_file = "impl/connectors/p_conn_mcp_entry_design_core/mcp_design_forward/mcp_design_forward.ts"
caller_line = 26
callee_symbol = "GenerateThemeResult"
callee_site = "ssot_design_schema"
bond_id = "ssot_conn_mcp_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 143
target_end_line = 145

[[edges]]
edge_id = "e003"
caller_symbol = "forwardGenerateTheme"
caller_file = "impl/connectors/p_conn_mcp_entry_design_core/mcp_design_forward/mcp_design_forward.ts"
caller_line = 27
callee_symbol = "generateTheme"
callee_site = "design_plane_compose"
bond_id = "@P_conn_mcp_entry_design_core"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_design_core/design_plane_compose/design_plane_compose.ts"
target_start_line = 32
target_end_line = 40

[[edges]]
edge_id = "e004"
caller_symbol = "forwardGenerateTheme"
caller_file = "impl/connectors/p_conn_mcp_entry_design_core/mcp_design_forward/mcp_design_forward.ts"
caller_line = 27
callee_symbol = "projectGenerateTheme"
callee_site = "mcp_design_project"
bond_id = "edge_mcp_design_forward_to_mcp_design_project"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/connectors/p_conn_mcp_entry_design_core/mcp_design_project/mcp_design_project.ts"
target_start_line = 7
target_end_line = 14

[[edges]]
edge_id = "e005"
caller_symbol = "forwardProposeLayout"
caller_file = "impl/connectors/p_conn_mcp_entry_design_core/mcp_design_forward/mcp_design_forward.ts"
caller_line = 30
callee_symbol = "ProposeLayoutCall"
callee_site = "ssot_design_schema"
bond_id = "ssot_conn_mcp_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 130
target_end_line = 135

[[edges]]
edge_id = "e006"
caller_symbol = "forwardProposeLayout"
caller_file = "impl/connectors/p_conn_mcp_entry_design_core/mcp_design_forward/mcp_design_forward.ts"
caller_line = 30
callee_symbol = "ProposeLayoutResult"
callee_site = "ssot_design_schema"
bond_id = "ssot_conn_mcp_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 147
target_end_line = 153

[[edges]]
edge_id = "e007"
caller_symbol = "forwardProposeLayout"
caller_file = "impl/connectors/p_conn_mcp_entry_design_core/mcp_design_forward/mcp_design_forward.ts"
caller_line = 31
callee_symbol = "proposeLayout"
callee_site = "design_plane_compose"
bond_id = "@P_conn_mcp_entry_design_core"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_design_core/design_plane_compose/design_plane_compose.ts"
target_start_line = 42
target_end_line = 72

[[edges]]
edge_id = "e008"
caller_symbol = "forwardProposeLayout"
caller_file = "impl/connectors/p_conn_mcp_entry_design_core/mcp_design_forward/mcp_design_forward.ts"
caller_line = 31
callee_symbol = "projectProposeLayout"
callee_site = "mcp_design_project"
bond_id = "edge_mcp_design_forward_to_mcp_design_project"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/connectors/p_conn_mcp_entry_design_core/mcp_design_project/mcp_design_project.ts"
target_start_line = 16
target_end_line = 23

[[edges]]
edge_id = "e009"
caller_symbol = "forwardCompileCss"
caller_file = "impl/connectors/p_conn_mcp_entry_design_core/mcp_design_forward/mcp_design_forward.ts"
caller_line = 34
callee_symbol = "CompileCssCall"
callee_site = "ssot_design_schema"
bond_id = "ssot_conn_mcp_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 137
target_end_line = 141

[[edges]]
edge_id = "e010"
caller_symbol = "forwardCompileCss"
caller_file = "impl/connectors/p_conn_mcp_entry_design_core/mcp_design_forward/mcp_design_forward.ts"
caller_line = 34
callee_symbol = "CompileCssResult"
callee_site = "ssot_design_schema"
bond_id = "ssot_conn_mcp_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 155
target_end_line = 157

[[edges]]
edge_id = "e011"
caller_symbol = "forwardCompileCss"
caller_file = "impl/connectors/p_conn_mcp_entry_design_core/mcp_design_forward/mcp_design_forward.ts"
caller_line = 35
callee_symbol = "compileCss"
callee_site = "design_plane_compose"
bond_id = "@P_conn_mcp_entry_design_core"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_design_core/design_plane_compose/design_plane_compose.ts"
target_start_line = 74
target_end_line = 96

[[edges]]
edge_id = "e012"
caller_symbol = "forwardCompileCss"
caller_file = "impl/connectors/p_conn_mcp_entry_design_core/mcp_design_forward/mcp_design_forward.ts"
caller_line = 35
callee_symbol = "projectCompileCss"
callee_site = "mcp_design_project"
bond_id = "edge_mcp_design_forward_to_mcp_design_project"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/connectors/p_conn_mcp_entry_design_core/mcp_design_project/mcp_design_project.ts"
target_start_line = 25
target_end_line = 31

[[edges]]
edge_id = "e013"
caller_symbol = "forwardReadTheme"
caller_file = "impl/connectors/p_conn_mcp_entry_design_core/mcp_design_forward/mcp_design_forward.ts"
caller_line = 38
callee_symbol = "ThemeReadResult"
callee_site = "ssot_design_schema"
bond_id = "ssot_conn_mcp_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 159
target_end_line = 161

[[edges]]
edge_id = "e014"
caller_symbol = "forwardReadTheme"
caller_file = "impl/connectors/p_conn_mcp_entry_design_core/mcp_design_forward/mcp_design_forward.ts"
caller_line = 39
callee_symbol = "readTheme"
callee_site = "design_plane_compose"
bond_id = "@P_conn_mcp_entry_design_core"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_design_core/design_plane_compose/design_plane_compose.ts"
target_start_line = 98
target_end_line = 108

[[edges]]
edge_id = "e015"
caller_symbol = "forwardReadLayout"
caller_file = "impl/connectors/p_conn_mcp_entry_design_core/mcp_design_forward/mcp_design_forward.ts"
caller_line = 42
callee_symbol = "LayoutReadResult"
callee_site = "ssot_design_schema"
bond_id = "ssot_conn_mcp_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 163
target_end_line = 165

[[edges]]
edge_id = "e016"
caller_symbol = "forwardReadLayout"
caller_file = "impl/connectors/p_conn_mcp_entry_design_core/mcp_design_forward/mcp_design_forward.ts"
caller_line = 43
callee_symbol = "readLayout"
callee_site = "design_plane_compose"
bond_id = "@P_conn_mcp_entry_design_core"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_design_core/design_plane_compose/design_plane_compose.ts"
target_start_line = 110
target_end_line = 120

[[edges]]
edge_id = "e017"
caller_symbol = "forwardReadCss"
caller_file = "impl/connectors/p_conn_mcp_entry_design_core/mcp_design_forward/mcp_design_forward.ts"
caller_line = 46
callee_symbol = "CssReadResult"
callee_site = "ssot_design_schema"
bond_id = "ssot_conn_mcp_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 167
target_end_line = 169

[[edges]]
edge_id = "e018"
caller_symbol = "forwardReadCss"
caller_file = "impl/connectors/p_conn_mcp_entry_design_core/mcp_design_forward/mcp_design_forward.ts"
caller_line = 47
callee_symbol = "readCss"
callee_site = "design_plane_compose"
bond_id = "@P_conn_mcp_entry_design_core"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_design_core/design_plane_compose/design_plane_compose.ts"
target_start_line = 122
target_end_line = 132
