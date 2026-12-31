[header]
schema_version = "2.0"
trg_id = "trg_handoff_join_verify_001"
rg_ref = "proto/p_handoff_gate/handoff_join_verify/handoff_join_verify.rg"
site_id = "handoff_join_verify"
law_rank = 0
lang = "ts"
source_digest = "sha256:89eb2c8381bddfb4ef8de208e79966ed382f548a32b9dfbb07495a94dc169723"

[[edges]]
edge_id = "e001"
caller_symbol = "verifyJoin"
caller_file = "impl/p_handoff_gate/handoff_join_verify/handoff_join_verify.ts"
caller_line = 12
callee_symbol = "SPACING_STEPS"
callee_site = "ssot_design_schema"
bond_id = "ssot_handoff_gate"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e002"
caller_symbol = "verifyJoin"
caller_file = "impl/p_handoff_gate/handoff_join_verify/handoff_join_verify.ts"
caller_line = 27
callee_symbol = "JoinVerifyInput"
callee_site = "handoff_gate_port"
bond_id = "edge_handoff_join_verify_to_handoff_gate_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_handoff_gate/handoff_gate_port/handoff_gate_port.ts"
target_start_line = 13
target_end_line = 22

[[edges]]
edge_id = "e003"
caller_symbol = "verifyJoin"
caller_file = "impl/p_handoff_gate/handoff_join_verify/handoff_join_verify.ts"
caller_line = 27
callee_symbol = "JoinVerifyResult"
callee_site = "ssot_handoff_contract"
bond_id = "ssot_handoff_gate"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_handoff_contract/ssot_handoff_contract.ts"
target_start_line = 62
target_end_line = 72

[[edges]]
edge_id = "e004"
caller_symbol = "verifyJoin"
caller_file = "impl/p_handoff_gate/handoff_join_verify/handoff_join_verify.ts"
caller_line = 28
callee_symbol = "JoinViolation"
callee_site = "ssot_handoff_contract"
bond_id = "ssot_handoff_gate"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_handoff_contract/ssot_handoff_contract.ts"
target_start_line = 28
target_end_line = 32

[[edges]]
edge_id = "e005"
caller_symbol = "verifyJoin"
caller_file = "impl/p_handoff_gate/handoff_join_verify/handoff_join_verify.ts"
caller_line = 109
callee_symbol = "DISCRETE_STATES"
callee_site = "ssot_axiom_schema"
bond_id = "ssot_handoff_gate"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 40
target_end_line = 40

[[edges]]
edge_id = "e006"
caller_symbol = "verifyJoin"
caller_file = "impl/p_handoff_gate/handoff_join_verify/handoff_join_verify.ts"
caller_line = 195
callee_symbol = "JoinArtifactHashes"
callee_site = "ssot_handoff_contract"
bond_id = "ssot_handoff_gate"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_handoff_contract/ssot_handoff_contract.ts"
target_start_line = 43
target_end_line = 50

[[edges]]
edge_id = "e007"
caller_symbol = "verifyJoin"
caller_file = "impl/p_handoff_gate/handoff_join_verify/handoff_join_verify.ts"
caller_line = 205
callee_symbol = "JoinVerifyRecord"
callee_site = "ssot_handoff_contract"
bond_id = "ssot_handoff_gate"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_handoff_contract/ssot_handoff_contract.ts"
target_start_line = 52
target_end_line = 60
