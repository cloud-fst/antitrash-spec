[header]
schema_version = "2.0"
trg_id = "trg_handoff_core_project_001"
rg_ref = "proto/connectors/p_conn_handoff_gate_spec_core/handoff_core_project/handoff_core_project.rg"
site_id = "handoff_core_project"
law_rank = 0
lang = "ts"
source_digest = "sha256:37d74e8f43e3bad22d3a22c708e8d36639bf37bac3e5794df34f6ff6b7eb2ef4"

[[edges]]
edge_id = "e001"
caller_symbol = "projectSpecRead"
caller_file = "impl/connectors/p_conn_handoff_gate_spec_core/handoff_core_project/handoff_core_project.ts"
caller_line = 3
callee_symbol = "PageRef"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_conn_handoff_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 91
target_end_line = 94
