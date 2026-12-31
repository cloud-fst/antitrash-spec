[header]
schema_version = "2.0"
trg_id = "trg_ssot_invoke_contract_001"
rg_ref = "proto/p_ssot/ssot_invoke_contract/ssot_invoke_contract.rg"
site_id = "ssot_invoke_contract"
law_rank = 0
lang = "ts"
source_digest = "sha256:bd75309ee0d5944f68057fef01646f5a1ebb8f063dce6be7d0cb764b7651c322"

[[edges]]
edge_id = "e001"
caller_symbol = "InvokeRequest"
caller_file = "impl/p_ssot/ssot_invoke_contract/ssot_invoke_contract.ts"
caller_line = 23
callee_symbol = "JsonValue"
callee_site = "ssot_axiom_schema"
bond_id = "edge_ssot_invoke_contract_to_ssot_axiom_schema"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 3
target_end_line = 9

[[edges]]
edge_id = "e002"
caller_symbol = "InvokeResult"
caller_file = "impl/p_ssot/ssot_invoke_contract/ssot_invoke_contract.ts"
caller_line = 42
callee_symbol = "JsonValue"
callee_site = "ssot_axiom_schema"
bond_id = "edge_ssot_invoke_contract_to_ssot_axiom_schema"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 3
target_end_line = 9
