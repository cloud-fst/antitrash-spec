[header]
schema_version = "2.0"
trg_id = "trg_mcp_handoff_project_001"
rg_ref = "proto/connectors/p_conn_mcp_entry_handoff_gate/mcp_handoff_project/mcp_handoff_project.rg"
site_id = "mcp_handoff_project"
law_rank = 0
lang = "ts"
source_digest = "sha256:5d349d846958fc4eb4241c9ff409b4749ef95fb5ed42ac193f237386c9c267d5"

[[edges]]
edge_id = "e001"
caller_symbol = "projectJoinVerify"
caller_file = "impl/connectors/p_conn_mcp_entry_handoff_gate/mcp_handoff_project/mcp_handoff_project.ts"
caller_line = 6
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
caller_symbol = "projectHandoffRead"
caller_file = "impl/connectors/p_conn_mcp_entry_handoff_gate/mcp_handoff_project/mcp_handoff_project.ts"
caller_line = 17
callee_symbol = "HandoffReadCall"
callee_site = "ssot_handoff_contract"
bond_id = "ssot_conn_mcp_handoff_gate"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_handoff_contract/ssot_handoff_contract.ts"
target_start_line = 88
target_end_line = 92
