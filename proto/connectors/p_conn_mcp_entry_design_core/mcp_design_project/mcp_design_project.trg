[header]
schema_version = "2.0"
trg_id = "trg_mcp_design_project_001"
rg_ref = "proto/connectors/p_conn_mcp_entry_design_core/mcp_design_project/mcp_design_project.rg"
site_id = "mcp_design_project"
law_rank = 0
lang = "ts"
source_digest = "sha256:a5fc8f2260d8c26abca59fca08df3af9bf7260376741a694e06dc091a4a3ea01"

[[edges]]
edge_id = "e001"
caller_symbol = "projectGenerateTheme"
caller_file = "impl/connectors/p_conn_mcp_entry_design_core/mcp_design_project/mcp_design_project.ts"
caller_line = 7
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
caller_symbol = "projectProposeLayout"
caller_file = "impl/connectors/p_conn_mcp_entry_design_core/mcp_design_project/mcp_design_project.ts"
caller_line = 16
callee_symbol = "ProposeLayoutCall"
callee_site = "ssot_design_schema"
bond_id = "ssot_conn_mcp_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 130
target_end_line = 135

[[edges]]
edge_id = "e003"
caller_symbol = "projectCompileCss"
caller_file = "impl/connectors/p_conn_mcp_entry_design_core/mcp_design_project/mcp_design_project.ts"
caller_line = 25
callee_symbol = "CompileCssCall"
callee_site = "ssot_design_schema"
bond_id = "ssot_conn_mcp_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 137
target_end_line = 141
