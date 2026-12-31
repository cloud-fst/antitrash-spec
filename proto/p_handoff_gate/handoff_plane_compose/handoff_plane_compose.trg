[header]
schema_version = "2.0"
trg_id = "trg_handoff_plane_compose_001"
rg_ref = "proto/p_handoff_gate/handoff_plane_compose/handoff_plane_compose.rg"
site_id = "handoff_plane_compose"
law_rank = 0
lang = "ts"
source_digest = "sha256:78af2f5a007466e6ed77061baba104b5ee2ae7743f2f5b26dcf345ab39286a1a"

[[edges]]
edge_id = "e001"
caller_symbol = "verifyHandoffJoin"
caller_file = "impl/p_handoff_gate/handoff_plane_compose/handoff_plane_compose.ts"
caller_line = 19
callee_symbol = "createHandoffStore"
callee_site = "handoff_store_io"
bond_id = "edge_handoff_plane_compose_to_handoff_store_io"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_handoff_gate/handoff_store_io/handoff_store_io.ts"
target_start_line = 43
target_end_line = 77

[[edges]]
edge_id = "e002"
caller_symbol = "verifyHandoffJoin"
caller_file = "impl/p_handoff_gate/handoff_plane_compose/handoff_plane_compose.ts"
caller_line = 21
callee_symbol = "Failure"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_handoff_gate"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 39
target_end_line = 44

[[edges]]
edge_id = "e003"
caller_symbol = "verifyHandoffJoin"
caller_file = "impl/p_handoff_gate/handoff_plane_compose/handoff_plane_compose.ts"
caller_line = 28
callee_symbol = "JoinVerifyCall"
callee_site = "ssot_handoff_contract"
bond_id = "ssot_handoff_gate"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_handoff_contract/ssot_handoff_contract.ts"
target_start_line = 34
target_end_line = 41

[[edges]]
edge_id = "e004"
caller_symbol = "verifyHandoffJoin"
caller_file = "impl/p_handoff_gate/handoff_plane_compose/handoff_plane_compose.ts"
caller_line = 28
callee_symbol = "JoinVerifyResult"
callee_site = "ssot_handoff_contract"
bond_id = "ssot_handoff_gate"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_handoff_contract/ssot_handoff_contract.ts"
target_start_line = 62
target_end_line = 72

[[edges]]
edge_id = "e005"
caller_symbol = "verifyHandoffJoin"
caller_file = "impl/p_handoff_gate/handoff_plane_compose/handoff_plane_compose.ts"
caller_line = 29
callee_symbol = "JoinViolation"
callee_site = "ssot_handoff_contract"
bond_id = "ssot_handoff_gate"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_handoff_contract/ssot_handoff_contract.ts"
target_start_line = 28
target_end_line = 32

[[edges]]
edge_id = "e006"
caller_symbol = "verifyHandoffJoin"
caller_file = "impl/p_handoff_gate/handoff_plane_compose/handoff_plane_compose.ts"
caller_line = 31
callee_symbol = "forwardReadSpec"
callee_site = "handoff_core_forward"
bond_id = "@P_conn_handoff_gate_spec_core"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/connectors/p_conn_handoff_gate_spec_core/handoff_core_forward/handoff_core_forward.ts"
target_start_line = 5
target_end_line = 7

[[edges]]
edge_id = "e007"
caller_symbol = "verifyHandoffJoin"
caller_file = "impl/p_handoff_gate/handoff_plane_compose/handoff_plane_compose.ts"
caller_line = 35
callee_symbol = "forwardReadTheme"
callee_site = "handoff_design_forward"
bond_id = "@P_conn_handoff_gate_design_core"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/connectors/p_conn_handoff_gate_design_core/handoff_design_forward/handoff_design_forward.ts"
target_start_line = 15
target_end_line = 18

[[edges]]
edge_id = "e008"
caller_symbol = "verifyHandoffJoin"
caller_file = "impl/p_handoff_gate/handoff_plane_compose/handoff_plane_compose.ts"
caller_line = 39
callee_symbol = "forwardReadLayout"
callee_site = "handoff_design_forward"
bond_id = "@P_conn_handoff_gate_design_core"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/connectors/p_conn_handoff_gate_design_core/handoff_design_forward/handoff_design_forward.ts"
target_start_line = 20
target_end_line = 23

[[edges]]
edge_id = "e009"
caller_symbol = "verifyHandoffJoin"
caller_file = "impl/p_handoff_gate/handoff_plane_compose/handoff_plane_compose.ts"
caller_line = 43
callee_symbol = "forwardReadCss"
callee_site = "handoff_design_forward"
bond_id = "@P_conn_handoff_gate_design_core"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/connectors/p_conn_handoff_gate_design_core/handoff_design_forward/handoff_design_forward.ts"
target_start_line = 25
target_end_line = 28

[[edges]]
edge_id = "e010"
caller_symbol = "verifyHandoffJoin"
caller_file = "impl/p_handoff_gate/handoff_plane_compose/handoff_plane_compose.ts"
caller_line = 50
callee_symbol = "forwardReadKit"
callee_site = "handoff_design_forward"
bond_id = "@P_conn_handoff_gate_design_core"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/connectors/p_conn_handoff_gate_design_core/handoff_design_forward/handoff_design_forward.ts"
target_start_line = 30
target_end_line = 33

[[edges]]
edge_id = "e011"
caller_symbol = "verifyHandoffJoin"
caller_file = "impl/p_handoff_gate/handoff_plane_compose/handoff_plane_compose.ts"
caller_line = 66
callee_symbol = "verifyJoin"
callee_site = "handoff_join_verify"
bond_id = "edge_handoff_plane_compose_to_handoff_join_verify"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_handoff_gate/handoff_join_verify/handoff_join_verify.ts"
target_start_line = 27
target_end_line = 220

[[edges]]
edge_id = "e012"
caller_symbol = "verifyHandoffJoin"
caller_file = "impl/p_handoff_gate/handoff_plane_compose/handoff_plane_compose.ts"
caller_line = 85
callee_symbol = "HandoffStoreError"
callee_site = "handoff_store_io"
bond_id = "edge_handoff_plane_compose_to_handoff_store_io"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_handoff_gate/handoff_store_io/handoff_store_io.ts"
target_start_line = 11
target_end_line = 19

[[edges]]
edge_id = "e013"
caller_symbol = "readHandoffBundle"
caller_file = "impl/p_handoff_gate/handoff_plane_compose/handoff_plane_compose.ts"
caller_line = 96
callee_symbol = "HandoffReadCall"
callee_site = "ssot_handoff_contract"
bond_id = "ssot_handoff_gate"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_handoff_contract/ssot_handoff_contract.ts"
target_start_line = 88
target_end_line = 92

[[edges]]
edge_id = "e014"
caller_symbol = "readHandoffBundle"
caller_file = "impl/p_handoff_gate/handoff_plane_compose/handoff_plane_compose.ts"
caller_line = 96
callee_symbol = "HandoffReadResult"
callee_site = "ssot_handoff_contract"
bond_id = "ssot_handoff_gate"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_handoff_contract/ssot_handoff_contract.ts"
target_start_line = 94
target_end_line = 96

[[edges]]
edge_id = "e015"
caller_symbol = "readHandoffBundle"
caller_file = "impl/p_handoff_gate/handoff_plane_compose/handoff_plane_compose.ts"
caller_line = 111
callee_symbol = "HandoffStoreError"
callee_site = "handoff_store_io"
bond_id = "edge_handoff_plane_compose_to_handoff_store_io"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_handoff_gate/handoff_store_io/handoff_store_io.ts"
target_start_line = 11
target_end_line = 19
