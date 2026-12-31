[header]
schema_version = "2.0"
trg_id = "trg_mcp_playground_port_001"
rg_ref = "proto/p_mcp_entry/mcp_playground_port/mcp_playground_port.rg"
site_id = "mcp_playground_port"
law_rank = 0
lang = "ts"
source_digest = "sha256:701b6de47d1496ee1df086588a92bd22304dc058169cdc882c2902406e1c83cf"

[[edges]]
edge_id = "e001"
caller_symbol = "RoundUpdatedEvent"
caller_file = "impl/p_mcp_entry/mcp_playground_port/mcp_playground_port.ts"
caller_line = 18
callee_symbol = "DriverSource"
callee_site = "ssot_run_state"
bond_id = "ssot_mcp_entry"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 24
target_end_line = 24
