[header]
schema_version = "2.0"
trg_id = "trg_mcp_prompt_serve_001"
rg_ref = "proto/p_mcp_entry/mcp_prompt_serve/mcp_prompt_serve.rg"
site_id = "mcp_prompt_serve"
law_rank = 0
lang = "ts"
source_digest = "sha256:b62f624e55116498e5af10e734a4f0ec1e1d9c9ff8fa88a62264f0383b3ed3c9"

[[edges]]
edge_id = "e001"
caller_symbol = "registerPrompts"
caller_file = "impl/p_mcp_entry/mcp_prompt_serve/mcp_prompt_serve.ts"
caller_line = 8
callee_symbol = "SAFE_ID_PATTERN"
callee_site = "ssot_run_state"
bond_id = "ssot_mcp_entry"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 21
target_end_line = 21

[[edges]]
edge_id = "e002"
caller_symbol = "registerPrompts"
caller_file = "impl/p_mcp_entry/mcp_prompt_serve/mcp_prompt_serve.ts"
caller_line = 11
callee_symbol = "PLAYGROUND_MAX_ROUNDS"
callee_site = "ssot_run_state"
bond_id = "ssot_mcp_entry"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 19
target_end_line = 19

[[edges]]
edge_id = "e003"
caller_symbol = "registerPrompts"
caller_file = "impl/p_mcp_entry/mcp_prompt_serve/mcp_prompt_serve.ts"
caller_line = 13
callee_symbol = "PLAYGROUND_MAX_ROUNDS"
callee_site = "ssot_run_state"
bond_id = "ssot_mcp_entry"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 19
target_end_line = 19

[[edges]]
edge_id = "e004"
caller_symbol = "registerPrompts"
caller_file = "impl/p_mcp_entry/mcp_prompt_serve/mcp_prompt_serve.ts"
caller_line = 31
callee_symbol = "EntryContext"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_mcp_entry"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 212
target_end_line = 220
