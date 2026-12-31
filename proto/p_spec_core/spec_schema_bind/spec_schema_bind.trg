[header]
schema_version = "2.0"
trg_id = "trg_spec_schema_bind_001"
rg_ref = "proto/p_spec_core/spec_schema_bind/spec_schema_bind.rg"
site_id = "spec_schema_bind"
law_rank = 0
lang = "ts"
source_digest = "sha256:43b282452e2d0c3c4524eab8bebe5cd076c34ea2b5df106bb26c524e1865089b"

[[edges]]
edge_id = "e001"
caller_symbol = "ValidateSpec"
caller_file = "impl/p_spec_core/spec_schema_bind/spec_schema_bind.ts"
caller_line = 6
callee_symbol = "JsonValue"
callee_site = "ssot_axiom_schema"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 3
target_end_line = 9

[[edges]]
edge_id = "e002"
caller_symbol = "ValidateSpec"
caller_file = "impl/p_spec_core/spec_schema_bind/spec_schema_bind.ts"
caller_line = 6
callee_symbol = "ValidationResult"
callee_site = "ssot_rule_catalog"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_rule_catalog/ssot_rule_catalog.ts"
target_start_line = 51
target_end_line = 53

[[edges]]
edge_id = "e003"
caller_symbol = "StoredLivingSpec"
caller_file = "impl/p_spec_core/spec_schema_bind/spec_schema_bind.ts"
caller_line = 9
callee_symbol = "LivingSpec"
callee_site = "ssot_axiom_schema"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 160
target_end_line = 167

[[edges]]
edge_id = "e004"
caller_symbol = "ParseResult"
caller_file = "impl/p_spec_core/spec_schema_bind/spec_schema_bind.ts"
caller_line = 12
callee_symbol = "LivingSpec"
callee_site = "ssot_axiom_schema"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 160
target_end_line = 167

[[edges]]
edge_id = "e005"
caller_symbol = "ParseResult"
caller_file = "impl/p_spec_core/spec_schema_bind/spec_schema_bind.ts"
caller_line = 13
callee_symbol = "ValidationResult"
callee_site = "ssot_rule_catalog"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_rule_catalog/ssot_rule_catalog.ts"
target_start_line = 51
target_end_line = 53
