[header]
schema_version = "2.0"
trg_id = "trg_handoff_store_io_001"
rg_ref = "proto/p_handoff_gate/handoff_store_io/handoff_store_io.rg"
site_id = "handoff_store_io"
law_rank = 0
lang = "ts"
source_digest = "sha256:c5df0a6579e08c3eb6fc33c67d14536f13b73a812ddcaf13431c6f9007e02a80"

[[edges]]
edge_id = "e001"
caller_symbol = "createHandoffStore"
caller_file = "impl/p_handoff_gate/handoff_store_io/handoff_store_io.ts"
caller_line = 43
callee_symbol = "HandoffStore"
callee_site = "handoff_gate_port"
bond_id = "edge_handoff_store_io_to_handoff_gate_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_handoff_gate/handoff_gate_port/handoff_gate_port.ts"
target_start_line = 24
target_end_line = 28

[[edges]]
edge_id = "e002"
caller_symbol = "createHandoffStore"
caller_file = "impl/p_handoff_gate/handoff_store_io/handoff_store_io.ts"
caller_line = 45
callee_symbol = "JoinVerifyRecord"
callee_site = "ssot_handoff_contract"
bond_id = "ssot_handoff_gate"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_handoff_contract/ssot_handoff_contract.ts"
target_start_line = 52
target_end_line = 60

[[edges]]
edge_id = "e003"
caller_symbol = "createHandoffStore"
caller_file = "impl/p_handoff_gate/handoff_store_io/handoff_store_io.ts"
caller_line = 53
callee_symbol = "JoinVerifyRecord"
callee_site = "ssot_handoff_contract"
bond_id = "ssot_handoff_gate"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_handoff_contract/ssot_handoff_contract.ts"
target_start_line = 52
target_end_line = 60

[[edges]]
edge_id = "e004"
caller_symbol = "createHandoffStore"
caller_file = "impl/p_handoff_gate/handoff_store_io/handoff_store_io.ts"
caller_line = 59
callee_symbol = "JoinVerifyRecord"
callee_site = "ssot_handoff_contract"
bond_id = "ssot_handoff_gate"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_handoff_contract/ssot_handoff_contract.ts"
target_start_line = 52
target_end_line = 60

[[edges]]
edge_id = "e005"
caller_symbol = "createHandoffStore"
caller_file = "impl/p_handoff_gate/handoff_store_io/handoff_store_io.ts"
caller_line = 65
callee_symbol = "FrontendHandoffBundle"
callee_site = "ssot_handoff_contract"
bond_id = "ssot_handoff_gate"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_handoff_contract/ssot_handoff_contract.ts"
target_start_line = 74
target_end_line = 86

[[edges]]
edge_id = "e006"
caller_symbol = "createHandoffStore"
caller_file = "impl/p_handoff_gate/handoff_store_io/handoff_store_io.ts"
caller_line = 71
callee_symbol = "FrontendHandoffBundle"
callee_site = "ssot_handoff_contract"
bond_id = "ssot_handoff_gate"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_handoff_contract/ssot_handoff_contract.ts"
target_start_line = 74
target_end_line = 86
