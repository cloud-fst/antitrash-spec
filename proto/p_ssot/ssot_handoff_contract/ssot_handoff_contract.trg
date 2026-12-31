[header]
schema_version = "2.0"
trg_id = "trg_ssot_handoff_contract_001"
rg_ref = "proto/p_ssot/ssot_handoff_contract/ssot_handoff_contract.rg"
site_id = "ssot_handoff_contract"
law_rank = 0
lang = "ts"
source_digest = "sha256:d2b549f900da7a8fb05e70ad93d54213ccf85b723263389d94cfb5df81746df5"

[[edges]]
edge_id = "e001"
caller_symbol = "JoinVerifyResult"
caller_file = "impl/p_ssot/ssot_handoff_contract/ssot_handoff_contract.ts"
caller_line = 71
callee_symbol = "Failure"
callee_site = "ssot_mcp_contract"
bond_id = "edge_ssot_handoff_contract_to_ssot_mcp_contract"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 39
target_end_line = 44

[[edges]]
edge_id = "e002"
caller_symbol = "FrontendHandoffBundle"
caller_file = "impl/p_ssot/ssot_handoff_contract/ssot_handoff_contract.ts"
caller_line = 78
callee_symbol = "LivingSpec"
callee_site = "ssot_axiom_schema"
bond_id = "edge_ssot_handoff_contract_to_ssot_axiom_schema"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 160
target_end_line = 167

[[edges]]
edge_id = "e003"
caller_symbol = "FrontendHandoffBundle"
caller_file = "impl/p_ssot/ssot_handoff_contract/ssot_handoff_contract.ts"
caller_line = 79
callee_symbol = "ThemeTokenSpec"
callee_site = "ssot_design_schema"
bond_id = "edge_ssot_handoff_contract_to_ssot_design_schema"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 32
target_end_line = 39

[[edges]]
edge_id = "e004"
caller_symbol = "FrontendHandoffBundle"
caller_file = "impl/p_ssot/ssot_handoff_contract/ssot_handoff_contract.ts"
caller_line = 80
callee_symbol = "ThemeTokenSpec"
callee_site = "ssot_design_schema"
bond_id = "edge_ssot_handoff_contract_to_ssot_design_schema"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 32
target_end_line = 39

[[edges]]
edge_id = "e005"
caller_symbol = "FrontendHandoffBundle"
caller_file = "impl/p_ssot/ssot_handoff_contract/ssot_handoff_contract.ts"
caller_line = 81
callee_symbol = "LayoutGridSpec"
callee_site = "ssot_design_schema"
bond_id = "edge_ssot_handoff_contract_to_ssot_design_schema"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 57
target_end_line = 64

[[edges]]
edge_id = "e006"
caller_symbol = "FrontendHandoffBundle"
caller_file = "impl/p_ssot/ssot_handoff_contract/ssot_handoff_contract.ts"
caller_line = 82
callee_symbol = "CssBundleManifestSpec"
callee_site = "ssot_design_schema"
bond_id = "edge_ssot_handoff_contract_to_ssot_design_schema"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 89
target_end_line = 99

[[edges]]
edge_id = "e007"
caller_symbol = "FrontendHandoffBundle"
caller_file = "impl/p_ssot/ssot_handoff_contract/ssot_handoff_contract.ts"
caller_line = 83
callee_symbol = "MaterialKitSpec"
callee_site = "ssot_design_schema"
bond_id = "edge_ssot_handoff_contract_to_ssot_design_schema"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 109
target_end_line = 115

[[edges]]
edge_id = "e008"
caller_symbol = "HandoffReadResult"
caller_file = "impl/p_ssot/ssot_handoff_contract/ssot_handoff_contract.ts"
caller_line = 96
callee_symbol = "Failure"
callee_site = "ssot_mcp_contract"
bond_id = "edge_ssot_handoff_contract_to_ssot_mcp_contract"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 39
target_end_line = 44
