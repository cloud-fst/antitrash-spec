[header]
schema_version = "2.0"
trg_id = "trg_spec_pack_port_001"
rg_ref = "proto/p_spec_core/spec_pack_port/spec_pack_port.rg"
site_id = "spec_pack_port"
law_rank = 0
lang = "ts"
source_digest = "sha256:2b51c3ef8b31a514b6a57ed215808c00a65a3d32710627b42aacf8250ec380b9"

[[edges]]
edge_id = "e001"
caller_symbol = "RuleEvaluator"
caller_file = "impl/p_spec_core/spec_pack_port/spec_pack_port.ts"
caller_line = 6
callee_symbol = "LivingSpec"
callee_site = "ssot_axiom_schema"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 160
target_end_line = 167

[[edges]]
edge_id = "e002"
caller_symbol = "RuleEvaluator"
caller_file = "impl/p_spec_core/spec_pack_port/spec_pack_port.ts"
caller_line = 6
callee_symbol = "Violation"
callee_site = "ssot_rule_catalog"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_rule_catalog/ssot_rule_catalog.ts"
target_start_line = 45
target_end_line = 49

[[edges]]
edge_id = "e003"
caller_symbol = "DomainPack"
caller_file = "impl/p_spec_core/spec_pack_port/spec_pack_port.ts"
caller_line = 16
callee_symbol = "RuleDescriptor"
callee_site = "ssot_rule_catalog"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_rule_catalog/ssot_rule_catalog.ts"
target_start_line = 5
target_end_line = 9
