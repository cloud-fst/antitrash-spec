[header]
schema_version = "2.0"
trg_id = "trg_handoff_design_forward_001"
rg_ref = "proto/connectors/p_conn_handoff_gate_design_core/handoff_design_forward/handoff_design_forward.rg"
site_id = "handoff_design_forward"
law_rank = 0
lang = "ts"
source_digest = "sha256:857860c8bd46b95166b403eb2fc9dda955ac2ae46cedf0e4642235f27ab09b22"

[[edges]]
edge_id = "e001"
caller_symbol = "forwardReadTheme"
caller_file = "impl/connectors/p_conn_handoff_gate_design_core/handoff_design_forward/handoff_design_forward.ts"
caller_line = 15
callee_symbol = "ThemeReadResult"
callee_site = "ssot_design_schema"
bond_id = "ssot_conn_handoff_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 159
target_end_line = 161

[[edges]]
edge_id = "e002"
caller_symbol = "forwardReadTheme"
caller_file = "impl/connectors/p_conn_handoff_gate_design_core/handoff_design_forward/handoff_design_forward.ts"
caller_line = 16
callee_symbol = "projectDesignKey"
callee_site = "handoff_design_project"
bond_id = "edge_handoff_design_forward_to_handoff_design_project"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/connectors/p_conn_handoff_gate_design_core/handoff_design_project/handoff_design_project.ts"
target_start_line = 1
target_end_line = 9

[[edges]]
edge_id = "e003"
caller_symbol = "forwardReadTheme"
caller_file = "impl/connectors/p_conn_handoff_gate_design_core/handoff_design_forward/handoff_design_forward.ts"
caller_line = 17
callee_symbol = "readTheme"
callee_site = "design_plane_compose"
bond_id = "@P_conn_handoff_gate_design_core"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_design_core/design_plane_compose/design_plane_compose.ts"
target_start_line = 98
target_end_line = 108

[[edges]]
edge_id = "e004"
caller_symbol = "forwardReadLayout"
caller_file = "impl/connectors/p_conn_handoff_gate_design_core/handoff_design_forward/handoff_design_forward.ts"
caller_line = 20
callee_symbol = "LayoutReadResult"
callee_site = "ssot_design_schema"
bond_id = "ssot_conn_handoff_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 163
target_end_line = 165

[[edges]]
edge_id = "e005"
caller_symbol = "forwardReadLayout"
caller_file = "impl/connectors/p_conn_handoff_gate_design_core/handoff_design_forward/handoff_design_forward.ts"
caller_line = 21
callee_symbol = "projectDesignKey"
callee_site = "handoff_design_project"
bond_id = "edge_handoff_design_forward_to_handoff_design_project"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/connectors/p_conn_handoff_gate_design_core/handoff_design_project/handoff_design_project.ts"
target_start_line = 1
target_end_line = 9

[[edges]]
edge_id = "e006"
caller_symbol = "forwardReadLayout"
caller_file = "impl/connectors/p_conn_handoff_gate_design_core/handoff_design_forward/handoff_design_forward.ts"
caller_line = 22
callee_symbol = "readLayout"
callee_site = "design_plane_compose"
bond_id = "@P_conn_handoff_gate_design_core"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_design_core/design_plane_compose/design_plane_compose.ts"
target_start_line = 110
target_end_line = 120

[[edges]]
edge_id = "e007"
caller_symbol = "forwardReadCss"
caller_file = "impl/connectors/p_conn_handoff_gate_design_core/handoff_design_forward/handoff_design_forward.ts"
caller_line = 25
callee_symbol = "CssReadResult"
callee_site = "ssot_design_schema"
bond_id = "ssot_conn_handoff_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 167
target_end_line = 169

[[edges]]
edge_id = "e008"
caller_symbol = "forwardReadCss"
caller_file = "impl/connectors/p_conn_handoff_gate_design_core/handoff_design_forward/handoff_design_forward.ts"
caller_line = 26
callee_symbol = "projectDesignKey"
callee_site = "handoff_design_project"
bond_id = "edge_handoff_design_forward_to_handoff_design_project"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/connectors/p_conn_handoff_gate_design_core/handoff_design_project/handoff_design_project.ts"
target_start_line = 1
target_end_line = 9

[[edges]]
edge_id = "e009"
caller_symbol = "forwardReadCss"
caller_file = "impl/connectors/p_conn_handoff_gate_design_core/handoff_design_forward/handoff_design_forward.ts"
caller_line = 27
callee_symbol = "readCss"
callee_site = "design_plane_compose"
bond_id = "@P_conn_handoff_gate_design_core"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_design_core/design_plane_compose/design_plane_compose.ts"
target_start_line = 122
target_end_line = 132

[[edges]]
edge_id = "e010"
caller_symbol = "forwardReadKit"
caller_file = "impl/connectors/p_conn_handoff_gate_design_core/handoff_design_forward/handoff_design_forward.ts"
caller_line = 30
callee_symbol = "KitReadResult"
callee_site = "ssot_design_schema"
bond_id = "ssot_conn_handoff_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 171
target_end_line = 173

[[edges]]
edge_id = "e011"
caller_symbol = "forwardReadKit"
caller_file = "impl/connectors/p_conn_handoff_gate_design_core/handoff_design_forward/handoff_design_forward.ts"
caller_line = 31
callee_symbol = "projectDesignKey"
callee_site = "handoff_design_project"
bond_id = "edge_handoff_design_forward_to_handoff_design_project"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/connectors/p_conn_handoff_gate_design_core/handoff_design_project/handoff_design_project.ts"
target_start_line = 1
target_end_line = 9

[[edges]]
edge_id = "e012"
caller_symbol = "forwardReadKit"
caller_file = "impl/connectors/p_conn_handoff_gate_design_core/handoff_design_forward/handoff_design_forward.ts"
caller_line = 32
callee_symbol = "readKit"
callee_site = "design_plane_compose"
bond_id = "@P_conn_handoff_gate_design_core"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_design_core/design_plane_compose/design_plane_compose.ts"
target_start_line = 134
target_end_line = 150
