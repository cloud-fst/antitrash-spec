[header]
schema_version = "2.0"
trg_id = "trg_handoff_core_forward_001"
rg_ref = "proto/connectors/p_conn_handoff_gate_spec_core/handoff_core_forward/handoff_core_forward.rg"
site_id = "handoff_core_forward"
law_rank = 0
lang = "ts"
source_digest = "sha256:d927a2e60c13acb52431af59610f78a73ef621bd1b6e36a7a8e58c9bbbcf3164"

[[edges]]
edge_id = "e001"
caller_symbol = "forwardReadSpec"
caller_file = "impl/connectors/p_conn_handoff_gate_spec_core/handoff_core_forward/handoff_core_forward.ts"
caller_line = 5
callee_symbol = "PageRef"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_conn_handoff_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 91
target_end_line = 94

[[edges]]
edge_id = "e002"
caller_symbol = "forwardReadSpec"
caller_file = "impl/connectors/p_conn_handoff_gate_spec_core/handoff_core_forward/handoff_core_forward.ts"
caller_line = 5
callee_symbol = "ReadResult"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_conn_handoff_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 186
target_end_line = 186

[[edges]]
edge_id = "e003"
caller_symbol = "forwardReadSpec"
caller_file = "impl/connectors/p_conn_handoff_gate_spec_core/handoff_core_forward/handoff_core_forward.ts"
caller_line = 6
callee_symbol = "getPage"
callee_site = "spec_plane_compose"
bond_id = "@P_conn_handoff_gate_spec_core"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_spec_core/spec_plane_compose/spec_plane_compose.ts"
target_start_line = 52
target_end_line = 57

[[edges]]
edge_id = "e004"
caller_symbol = "forwardReadSpec"
caller_file = "impl/connectors/p_conn_handoff_gate_spec_core/handoff_core_forward/handoff_core_forward.ts"
caller_line = 6
callee_symbol = "projectSpecRead"
callee_site = "handoff_core_project"
bond_id = "edge_handoff_core_forward_to_handoff_core_project"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/connectors/p_conn_handoff_gate_spec_core/handoff_core_project/handoff_core_project.ts"
target_start_line = 3
target_end_line = 8
