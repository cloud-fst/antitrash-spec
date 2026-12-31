[header]
schema_version = "2.0"
trg_id = "trg_mcp_handoff_forward_001"
rg_ref = "proto/connectors/p_conn_mcp_entry_handoff_gate/mcp_handoff_forward/mcp_handoff_forward.rg"
site_id = "mcp_handoff_forward"
law_rank = 0
lang = "ts"
source_digest = "sha256:b20abc7248daff51e022c4cdbb4a3912db3fecc9db48c9c66639249c9184dbfa"

[[edges]]
edge_id = "e001"
caller_symbol = "forwardVerifyJoin"
caller_file = "impl/connectors/p_conn_mcp_entry_handoff_gate/mcp_handoff_forward/mcp_handoff_forward.ts"
caller_line = 13
callee_symbol = "JoinVerifyCall"
callee_site = "ssot_handoff_contract"
bond_id = "ssot_conn_mcp_handoff_gate"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_handoff_contract/ssot_handoff_contract.ts"
target_start_line = 34
target_end_line = 41

[[edges]]
edge_id = "e002"
caller_symbol = "forwardVerifyJoin"
caller_file = "impl/connectors/p_conn_mcp_entry_handoff_gate/mcp_handoff_forward/mcp_handoff_forward.ts"
caller_line = 13
callee_symbol = "JoinVerifyResult"
callee_site = "ssot_handoff_contract"
bond_id = "ssot_conn_mcp_handoff_gate"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_handoff_contract/ssot_handoff_contract.ts"
target_start_line = 62
target_end_line = 72

[[edges]]
edge_id = "e003"
caller_symbol = "forwardVerifyJoin"
caller_file = "impl/connectors/p_conn_mcp_entry_handoff_gate/mcp_handoff_forward/mcp_handoff_forward.ts"
caller_line = 14
callee_symbol = "verifyHandoffJoin"
callee_site = "handoff_plane_compose"
bond_id = "@P_conn_mcp_entry_handoff_gate"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_handoff_gate/handoff_plane_compose/handoff_plane_compose.ts"
target_start_line = 28
target_end_line = 94

[[edges]]
edge_id = "e004"
caller_symbol = "forwardVerifyJoin"
caller_file = "impl/connectors/p_conn_mcp_entry_handoff_gate/mcp_handoff_forward/mcp_handoff_forward.ts"
caller_line = 14
callee_symbol = "projectJoinVerify"
callee_site = "mcp_handoff_project"
bond_id = "edge_mcp_handoff_forward_to_mcp_handoff_project"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/connectors/p_conn_mcp_entry_handoff_gate/mcp_handoff_project/mcp_handoff_project.ts"
target_start_line = 6
target_end_line = 15

[[edges]]
edge_id = "e005"
caller_symbol = "forwardReadHandoff"
caller_file = "impl/connectors/p_conn_mcp_entry_handoff_gate/mcp_handoff_forward/mcp_handoff_forward.ts"
caller_line = 17
callee_symbol = "HandoffReadCall"
callee_site = "ssot_handoff_contract"
bond_id = "ssot_conn_mcp_handoff_gate"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_handoff_contract/ssot_handoff_contract.ts"
target_start_line = 88
target_end_line = 92

[[edges]]
edge_id = "e006"
caller_symbol = "forwardReadHandoff"
caller_file = "impl/connectors/p_conn_mcp_entry_handoff_gate/mcp_handoff_forward/mcp_handoff_forward.ts"
caller_line = 17
callee_symbol = "HandoffReadResult"
callee_site = "ssot_handoff_contract"
bond_id = "ssot_conn_mcp_handoff_gate"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_handoff_contract/ssot_handoff_contract.ts"
target_start_line = 94
target_end_line = 96

[[edges]]
edge_id = "e007"
caller_symbol = "forwardReadHandoff"
caller_file = "impl/connectors/p_conn_mcp_entry_handoff_gate/mcp_handoff_forward/mcp_handoff_forward.ts"
caller_line = 18
callee_symbol = "readHandoffBundle"
callee_site = "handoff_plane_compose"
bond_id = "@P_conn_mcp_entry_handoff_gate"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_handoff_gate/handoff_plane_compose/handoff_plane_compose.ts"
target_start_line = 96
target_end_line = 114

[[edges]]
edge_id = "e008"
caller_symbol = "forwardReadHandoff"
caller_file = "impl/connectors/p_conn_mcp_entry_handoff_gate/mcp_handoff_forward/mcp_handoff_forward.ts"
caller_line = 18
callee_symbol = "projectHandoffRead"
callee_site = "mcp_handoff_project"
bond_id = "edge_mcp_handoff_forward_to_mcp_handoff_project"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/connectors/p_conn_mcp_entry_handoff_gate/mcp_handoff_project/mcp_handoff_project.ts"
target_start_line = 17
target_end_line = 23
