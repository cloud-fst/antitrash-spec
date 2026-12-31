[header]
schema_version = "2.0"
trg_id = "trg_spec_pack_iam_001"
rg_ref = "proto/p_spec_core/spec_pack_iam/spec_pack_iam.rg"
site_id = "spec_pack_iam"
law_rank = 0
lang = "ts"
source_digest = "sha256:45723680052f01f8718972233a6268d794f2ebea983f0b988e19480578ef903b"

[[edges]]
edge_id = "e001"
caller_symbol = "IAM_AUTHZ_PACK"
caller_file = "impl/p_spec_core/spec_pack_iam/spec_pack_iam.ts"
caller_line = 7
callee_symbol = "IamRuleId"
callee_site = "ssot_rule_catalog"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_rule_catalog/ssot_rule_catalog.ts"
target_start_line = 41
target_end_line = 41

[[edges]]
edge_id = "e002"
caller_symbol = "IAM_AUTHZ_PACK"
caller_file = "impl/p_spec_core/spec_pack_iam/spec_pack_iam.ts"
caller_line = 7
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
caller_symbol = "IAM_AUTHZ_PACK"
caller_file = "impl/p_spec_core/spec_pack_iam/spec_pack_iam.ts"
caller_line = 10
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
caller_symbol = "IAM_AUTHZ_PACK"
caller_file = "impl/p_spec_core/spec_pack_iam/spec_pack_iam.ts"
caller_line = 10
callee_symbol = "DictionaryField"
callee_site = "ssot_axiom_schema"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 71
target_end_line = 82

[[edges]]
edge_id = "e005"
caller_symbol = "IAM_AUTHZ_PACK"
caller_file = "impl/p_spec_core/spec_pack_iam/spec_pack_iam.ts"
caller_line = 10
callee_symbol = "Violation"
callee_site = "ssot_rule_catalog"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_rule_catalog/ssot_rule_catalog.ts"
target_start_line = 45
target_end_line = 49

[[edges]]
edge_id = "e006"
caller_symbol = "IAM_AUTHZ_PACK"
caller_file = "impl/p_spec_core/spec_pack_iam/spec_pack_iam.ts"
caller_line = 14
callee_symbol = "LivingSpec"
callee_site = "ssot_axiom_schema"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 160
target_end_line = 167

[[edges]]
edge_id = "e007"
caller_symbol = "IAM_AUTHZ_PACK"
caller_file = "impl/p_spec_core/spec_pack_iam/spec_pack_iam.ts"
caller_line = 14
callee_symbol = "IamRuleId"
callee_site = "ssot_rule_catalog"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_rule_catalog/ssot_rule_catalog.ts"
target_start_line = 41
target_end_line = 41

[[edges]]
edge_id = "e008"
caller_symbol = "IAM_AUTHZ_PACK"
caller_file = "impl/p_spec_core/spec_pack_iam/spec_pack_iam.ts"
caller_line = 14
callee_symbol = "Violation"
callee_site = "ssot_rule_catalog"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_rule_catalog/ssot_rule_catalog.ts"
target_start_line = 45
target_end_line = 49

[[edges]]
edge_id = "e009"
caller_symbol = "IAM_AUTHZ_PACK"
caller_file = "impl/p_spec_core/spec_pack_iam/spec_pack_iam.ts"
caller_line = 22
callee_symbol = "LivingSpec"
callee_site = "ssot_axiom_schema"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 160
target_end_line = 167

[[edges]]
edge_id = "e010"
caller_symbol = "IAM_AUTHZ_PACK"
caller_file = "impl/p_spec_core/spec_pack_iam/spec_pack_iam.ts"
caller_line = 22
callee_symbol = "Violation"
callee_site = "ssot_rule_catalog"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_rule_catalog/ssot_rule_catalog.ts"
target_start_line = 45
target_end_line = 49

[[edges]]
edge_id = "e011"
caller_symbol = "IAM_AUTHZ_PACK"
caller_file = "impl/p_spec_core/spec_pack_iam/spec_pack_iam.ts"
caller_line = 24
callee_symbol = "Transition"
callee_site = "ssot_axiom_schema"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 121
target_end_line = 129

[[edges]]
edge_id = "e012"
caller_symbol = "IAM_AUTHZ_PACK"
caller_file = "impl/p_spec_core/spec_pack_iam/spec_pack_iam.ts"
caller_line = 41
callee_symbol = "IamRuleId"
callee_site = "ssot_rule_catalog"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_rule_catalog/ssot_rule_catalog.ts"
target_start_line = 41
target_end_line = 41

[[edges]]
edge_id = "e013"
caller_symbol = "IAM_AUTHZ_PACK"
caller_file = "impl/p_spec_core/spec_pack_iam/spec_pack_iam.ts"
caller_line = 41
callee_symbol = "RuleEvaluator"
callee_site = "spec_pack_port"
bond_id = "edge_spec_pack_iam_to_spec_pack_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_spec_core/spec_pack_port/spec_pack_port.ts"
target_start_line = 6
target_end_line = 6

[[edges]]
edge_id = "e014"
caller_symbol = "IAM_AUTHZ_PACK"
caller_file = "impl/p_spec_core/spec_pack_iam/spec_pack_iam.ts"
caller_line = 71
callee_symbol = "DomainPack"
callee_site = "spec_pack_port"
bond_id = "edge_spec_pack_iam_to_spec_pack_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_spec_core/spec_pack_port/spec_pack_port.ts"
target_start_line = 14
target_end_line = 19

[[edges]]
edge_id = "e015"
caller_symbol = "IAM_AUTHZ_PACK"
caller_file = "impl/p_spec_core/spec_pack_iam/spec_pack_iam.ts"
caller_line = 73
callee_symbol = "DOMAIN_PACK_RULES"
callee_site = "ssot_rule_catalog"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_ssot/ssot_rule_catalog/ssot_rule_catalog.ts"
target_start_line = 28
target_end_line = 38
