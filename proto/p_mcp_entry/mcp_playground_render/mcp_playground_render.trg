[header]
schema_version = "2.0"
trg_id = "trg_mcp_playground_render_001"
rg_ref = "proto/p_mcp_entry/mcp_playground_render/mcp_playground_render.rg"
site_id = "mcp_playground_render"
law_rank = 0
lang = "ts"
source_digest = "sha256:0c839428a8d44a80e8777255d9d1af7844395f697b5670726615a6996353938c"

[[edges]]
edge_id = "e001"
caller_symbol = "wrapWireframe"
caller_file = "impl/p_mcp_entry/mcp_playground_render/mcp_playground_render.ts"
caller_line = 8
callee_symbol = "RenderResult"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_mcp_entry"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 154
target_end_line = 162

[[edges]]
edge_id = "e002"
caller_symbol = "PLAYGROUND_JS"
caller_file = "impl/p_mcp_entry/mcp_playground_render/mcp_playground_render.ts"
caller_line = 203
callee_symbol = "DISCRETE_STATES"
callee_site = "ssot_axiom_schema"
bond_id = "ssot_mcp_entry"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 40
target_end_line = 40

[[edges]]
edge_id = "e003"
caller_symbol = "renderIndexPage"
caller_file = "impl/p_mcp_entry/mcp_playground_render/mcp_playground_render.ts"
caller_line = 349
callee_symbol = "IndexPageView"
callee_site = "mcp_playground_port"
bond_id = "edge_mcp_playground_render_to_mcp_playground_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_mcp_entry/mcp_playground_port/mcp_playground_port.ts"
target_start_line = 5
target_end_line = 7

[[edges]]
edge_id = "e004"
caller_symbol = "renderPlaygroundPage"
caller_file = "impl/p_mcp_entry/mcp_playground_render/mcp_playground_render.ts"
caller_line = 354
callee_symbol = "PlaygroundPageView"
callee_site = "mcp_playground_port"
bond_id = "edge_mcp_playground_render_to_mcp_playground_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_mcp_entry/mcp_playground_port/mcp_playground_port.ts"
target_start_line = 9
target_end_line = 12

[[edges]]
edge_id = "e005"
caller_symbol = "renderPlaygroundPage"
caller_file = "impl/p_mcp_entry/mcp_playground_render/mcp_playground_render.ts"
caller_line = 365
callee_symbol = "PLAYGROUND_MAX_ROUNDS"
callee_site = "ssot_run_state"
bond_id = "ssot_mcp_entry"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 19
target_end_line = 19
