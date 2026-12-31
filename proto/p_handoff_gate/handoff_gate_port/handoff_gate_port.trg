[header]
schema_version = "2.0"
trg_id = "trg_handoff_gate_port_001"
rg_ref = "proto/p_handoff_gate/handoff_gate_port/handoff_gate_port.rg"
site_id = "handoff_gate_port"
law_rank = 0
lang = "ts"
source_digest = "sha256:4575ca4b7d72872d94aaad0c2849650646e83dcc0896e2e7d1d3557a8c523bc6"

[[edges]]
edge_id = "e001"
caller_symbol = "JoinVerifyInput"
caller_file = "impl/p_handoff_gate/handoff_gate_port/handoff_gate_port.ts"
caller_line = 16
callee_symbol = "LivingSpec"
callee_site = "ssot_axiom_schema"
bond_id = "ssot_handoff_gate"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 160
target_end_line = 167

[[edges]]
edge_id = "e002"
caller_symbol = "JoinVerifyInput"
caller_file = "impl/p_handoff_gate/handoff_gate_port/handoff_gate_port.ts"
caller_line = 17
callee_symbol = "ThemePairRecord"
callee_site = "ssot_design_schema"
bond_id = "ssot_handoff_gate"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 41
target_end_line = 47

[[edges]]
edge_id = "e003"
caller_symbol = "JoinVerifyInput"
caller_file = "impl/p_handoff_gate/handoff_gate_port/handoff_gate_port.ts"
caller_line = 18
callee_symbol = "LayoutGridSpec"
callee_site = "ssot_design_schema"
bond_id = "ssot_handoff_gate"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 57
target_end_line = 64

[[edges]]
edge_id = "e004"
caller_symbol = "JoinVerifyInput"
caller_file = "impl/p_handoff_gate/handoff_gate_port/handoff_gate_port.ts"
caller_line = 19
callee_symbol = "CssBundleManifestSpec"
callee_site = "ssot_design_schema"
bond_id = "ssot_handoff_gate"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 89
target_end_line = 99

[[edges]]
edge_id = "e005"
caller_symbol = "JoinVerifyInput"
caller_file = "impl/p_handoff_gate/handoff_gate_port/handoff_gate_port.ts"
caller_line = 20
callee_symbol = "MaterialKitSpec"
callee_site = "ssot_design_schema"
bond_id = "ssot_handoff_gate"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 109
target_end_line = 115

[[edges]]
edge_id = "e006"
caller_symbol = "HandoffStore"
caller_file = "impl/p_handoff_gate/handoff_gate_port/handoff_gate_port.ts"
caller_line = 25
callee_symbol = "JoinVerifyRecord"
callee_site = "ssot_handoff_contract"
bond_id = "ssot_handoff_gate"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_handoff_contract/ssot_handoff_contract.ts"
target_start_line = 52
target_end_line = 60

[[edges]]
edge_id = "e007"
caller_symbol = "HandoffStore"
caller_file = "impl/p_handoff_gate/handoff_gate_port/handoff_gate_port.ts"
caller_line = 26
callee_symbol = "JoinVerifyRecord"
callee_site = "ssot_handoff_contract"
bond_id = "ssot_handoff_gate"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_handoff_contract/ssot_handoff_contract.ts"
target_start_line = 52
target_end_line = 60

[[edges]]
edge_id = "e008"
caller_symbol = "HandoffStore"
caller_file = "impl/p_handoff_gate/handoff_gate_port/handoff_gate_port.ts"
caller_line = 27
callee_symbol = "FrontendHandoffBundle"
callee_site = "ssot_handoff_contract"
bond_id = "ssot_handoff_gate"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_handoff_contract/ssot_handoff_contract.ts"
target_start_line = 74
target_end_line = 86
