[header]
schema_version = "2.0"
trg_id = "trg_spec_axiom_validate_001"
rg_ref = "proto/p_spec_core/spec_axiom_validate/spec_axiom_validate.rg"
site_id = "spec_axiom_validate"
law_rank = 0
lang = "ts"
source_digest = "sha256:792f3e14645e5b43ddd7804284265f23080544c5ffc0475f43395becf285fe7a"

[[edges]]
edge_id = "e001"
caller_symbol = "describeAxioms"
caller_file = "impl/p_spec_core/spec_axiom_validate/spec_axiom_validate.ts"
caller_line = 30
callee_symbol = "ELEMENT_KINDS"
callee_site = "ssot_axiom_schema"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 26
target_end_line = 37

[[edges]]
edge_id = "e002"
caller_symbol = "describeAxioms"
caller_file = "impl/p_spec_core/spec_axiom_validate/spec_axiom_validate.ts"
caller_line = 42
callee_symbol = "ZONE_COMPONENTS"
callee_site = "ssot_axiom_schema"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 11
target_end_line = 23

[[edges]]
edge_id = "e003"
caller_symbol = "describeAxioms"
caller_file = "impl/p_spec_core/spec_axiom_validate/spec_axiom_validate.ts"
caller_line = 106
callee_symbol = "RuleVocabulary"
callee_site = "spec_pack_port"
bond_id = "edge_spec_axiom_validate_to_spec_pack_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_spec_core/spec_pack_port/spec_pack_port.ts"
target_start_line = 8
target_end_line = 12

[[edges]]
edge_id = "e004"
caller_symbol = "runJudge"
caller_file = "impl/p_spec_core/spec_axiom_validate/spec_axiom_validate.ts"
caller_line = 125
callee_symbol = "Violation"
callee_site = "ssot_rule_catalog"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_rule_catalog/ssot_rule_catalog.ts"
target_start_line = 45
target_end_line = 49

[[edges]]
edge_id = "e005"
caller_symbol = "runJudge"
caller_file = "impl/p_spec_core/spec_axiom_validate/spec_axiom_validate.ts"
caller_line = 126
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
caller_symbol = "runJudge"
caller_file = "impl/p_spec_core/spec_axiom_validate/spec_axiom_validate.ts"
caller_line = 132
callee_symbol = "Violation"
callee_site = "ssot_rule_catalog"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_rule_catalog/ssot_rule_catalog.ts"
target_start_line = 45
target_end_line = 49

[[edges]]
edge_id = "e007"
caller_symbol = "runJudge"
caller_file = "impl/p_spec_core/spec_axiom_validate/spec_axiom_validate.ts"
caller_line = 141
callee_symbol = "LivingSpec"
callee_site = "ssot_axiom_schema"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 160
target_end_line = 167

[[edges]]
edge_id = "e008"
caller_symbol = "runJudge"
caller_file = "impl/p_spec_core/spec_axiom_validate/spec_axiom_validate.ts"
caller_line = 141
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
caller_symbol = "runJudge"
caller_file = "impl/p_spec_core/spec_axiom_validate/spec_axiom_validate.ts"
caller_line = 145
callee_symbol = "Violation"
callee_site = "ssot_rule_catalog"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_rule_catalog/ssot_rule_catalog.ts"
target_start_line = 45
target_end_line = 49

[[edges]]
edge_id = "e010"
caller_symbol = "runJudge"
caller_file = "impl/p_spec_core/spec_axiom_validate/spec_axiom_validate.ts"
caller_line = 184
callee_symbol = "LivingSpec"
callee_site = "ssot_axiom_schema"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 160
target_end_line = 167

[[edges]]
edge_id = "e011"
caller_symbol = "runJudge"
caller_file = "impl/p_spec_core/spec_axiom_validate/spec_axiom_validate.ts"
caller_line = 184
callee_symbol = "DomainPack"
callee_site = "spec_pack_port"
bond_id = "edge_spec_axiom_validate_to_spec_pack_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_spec_core/spec_pack_port/spec_pack_port.ts"
target_start_line = 14
target_end_line = 19

[[edges]]
edge_id = "e012"
caller_symbol = "runJudge"
caller_file = "impl/p_spec_core/spec_axiom_validate/spec_axiom_validate.ts"
caller_line = 184
callee_symbol = "Violation"
callee_site = "ssot_rule_catalog"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_rule_catalog/ssot_rule_catalog.ts"
target_start_line = 45
target_end_line = 49

[[edges]]
edge_id = "e013"
caller_symbol = "runJudge"
caller_file = "impl/p_spec_core/spec_axiom_validate/spec_axiom_validate.ts"
caller_line = 202
callee_symbol = "Transition"
callee_site = "ssot_axiom_schema"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 121
target_end_line = 129

[[edges]]
edge_id = "e014"
caller_symbol = "runJudge"
caller_file = "impl/p_spec_core/spec_axiom_validate/spec_axiom_validate.ts"
caller_line = 204
callee_symbol = "LivingSpec"
callee_site = "ssot_axiom_schema"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 160
target_end_line = 167

[[edges]]
edge_id = "e015"
caller_symbol = "runJudge"
caller_file = "impl/p_spec_core/spec_axiom_validate/spec_axiom_validate.ts"
caller_line = 204
callee_symbol = "Transition"
callee_site = "ssot_axiom_schema"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 121
target_end_line = 129

[[edges]]
edge_id = "e016"
caller_symbol = "runJudge"
caller_file = "impl/p_spec_core/spec_axiom_validate/spec_axiom_validate.ts"
caller_line = 204
callee_symbol = "Violation"
callee_site = "ssot_rule_catalog"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_rule_catalog/ssot_rule_catalog.ts"
target_start_line = 45
target_end_line = 49

[[edges]]
edge_id = "e017"
caller_symbol = "runJudge"
caller_file = "impl/p_spec_core/spec_axiom_validate/spec_axiom_validate.ts"
caller_line = 208
callee_symbol = "LivingSpec"
callee_site = "ssot_axiom_schema"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 160
target_end_line = 167

[[edges]]
edge_id = "e018"
caller_symbol = "runJudge"
caller_file = "impl/p_spec_core/spec_axiom_validate/spec_axiom_validate.ts"
caller_line = 208
callee_symbol = "Violation"
callee_site = "ssot_rule_catalog"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_rule_catalog/ssot_rule_catalog.ts"
target_start_line = 45
target_end_line = 49

[[edges]]
edge_id = "e019"
caller_symbol = "runJudge"
caller_file = "impl/p_spec_core/spec_axiom_validate/spec_axiom_validate.ts"
caller_line = 209
callee_symbol = "Transition"
callee_site = "ssot_axiom_schema"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 121
target_end_line = 129

[[edges]]
edge_id = "e020"
caller_symbol = "runJudge"
caller_file = "impl/p_spec_core/spec_axiom_validate/spec_axiom_validate.ts"
caller_line = 228
callee_symbol = "CoreRuleId"
callee_site = "ssot_rule_catalog"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_rule_catalog/ssot_rule_catalog.ts"
target_start_line = 26
target_end_line = 26

[[edges]]
edge_id = "e021"
caller_symbol = "runJudge"
caller_file = "impl/p_spec_core/spec_axiom_validate/spec_axiom_validate.ts"
caller_line = 228
callee_symbol = "RuleEvaluator"
callee_site = "spec_pack_port"
bond_id = "edge_spec_axiom_validate_to_spec_pack_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_spec_core/spec_pack_port/spec_pack_port.ts"
target_start_line = 6
target_end_line = 6

[[edges]]
edge_id = "e022"
caller_symbol = "runJudge"
caller_file = "impl/p_spec_core/spec_axiom_validate/spec_axiom_validate.ts"
caller_line = 314
callee_symbol = "Violation"
callee_site = "ssot_rule_catalog"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_rule_catalog/ssot_rule_catalog.ts"
target_start_line = 45
target_end_line = 49

[[edges]]
edge_id = "e023"
caller_symbol = "runJudge"
caller_file = "impl/p_spec_core/spec_axiom_validate/spec_axiom_validate.ts"
caller_line = 314
callee_symbol = "ValidationResult"
callee_site = "ssot_rule_catalog"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_rule_catalog/ssot_rule_catalog.ts"
target_start_line = 51
target_end_line = 53

[[edges]]
edge_id = "e024"
caller_symbol = "runJudge"
caller_file = "impl/p_spec_core/spec_axiom_validate/spec_axiom_validate.ts"
caller_line = 317
callee_symbol = "DomainPackRegistry"
callee_site = "spec_pack_port"
bond_id = "edge_spec_axiom_validate_to_spec_pack_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_spec_core/spec_pack_port/spec_pack_port.ts"
target_start_line = 21
target_end_line = 21

[[edges]]
edge_id = "e025"
caller_symbol = "runJudge"
caller_file = "impl/p_spec_core/spec_axiom_validate/spec_axiom_validate.ts"
caller_line = 317
callee_symbol = "DomainPack"
callee_site = "spec_pack_port"
bond_id = "edge_spec_axiom_validate_to_spec_pack_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_spec_core/spec_pack_port/spec_pack_port.ts"
target_start_line = 14
target_end_line = 19

[[edges]]
edge_id = "e026"
caller_symbol = "runJudge"
caller_file = "impl/p_spec_core/spec_axiom_validate/spec_axiom_validate.ts"
caller_line = 317
callee_symbol = "Violation"
callee_site = "ssot_rule_catalog"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_rule_catalog/ssot_rule_catalog.ts"
target_start_line = 45
target_end_line = 49

[[edges]]
edge_id = "e027"
caller_symbol = "runJudge"
caller_file = "impl/p_spec_core/spec_axiom_validate/spec_axiom_validate.ts"
caller_line = 318
callee_symbol = "DomainPack"
callee_site = "spec_pack_port"
bond_id = "edge_spec_axiom_validate_to_spec_pack_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_spec_core/spec_pack_port/spec_pack_port.ts"
target_start_line = 14
target_end_line = 19

[[edges]]
edge_id = "e028"
caller_symbol = "runJudge"
caller_file = "impl/p_spec_core/spec_axiom_validate/spec_axiom_validate.ts"
caller_line = 319
callee_symbol = "Violation"
callee_site = "ssot_rule_catalog"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_rule_catalog/ssot_rule_catalog.ts"
target_start_line = 45
target_end_line = 49

[[edges]]
edge_id = "e029"
caller_symbol = "runJudge"
caller_file = "impl/p_spec_core/spec_axiom_validate/spec_axiom_validate.ts"
caller_line = 328
callee_symbol = "JsonValue"
callee_site = "ssot_axiom_schema"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 3
target_end_line = 9

[[edges]]
edge_id = "e030"
caller_symbol = "runJudge"
caller_file = "impl/p_spec_core/spec_axiom_validate/spec_axiom_validate.ts"
caller_line = 328
callee_symbol = "DomainPack"
callee_site = "spec_pack_port"
bond_id = "edge_spec_axiom_validate_to_spec_pack_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_spec_core/spec_pack_port/spec_pack_port.ts"
target_start_line = 14
target_end_line = 19

[[edges]]
edge_id = "e031"
caller_symbol = "runJudge"
caller_file = "impl/p_spec_core/spec_axiom_validate/spec_axiom_validate.ts"
caller_line = 328
callee_symbol = "ParseResult"
callee_site = "spec_schema_bind"
bond_id = "edge_spec_axiom_validate_to_spec_schema_bind"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_spec_core/spec_schema_bind/spec_schema_bind.ts"
target_start_line = 11
target_end_line = 13

[[edges]]
edge_id = "e032"
caller_symbol = "runJudge"
caller_file = "impl/p_spec_core/spec_axiom_validate/spec_axiom_validate.ts"
caller_line = 333
callee_symbol = "LivingSpec"
callee_site = "ssot_axiom_schema"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 160
target_end_line = 167

[[edges]]
edge_id = "e033"
caller_symbol = "runJudge"
caller_file = "impl/p_spec_core/spec_axiom_validate/spec_axiom_validate.ts"
caller_line = 338
callee_symbol = "JsonValue"
callee_site = "ssot_axiom_schema"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 3
target_end_line = 9

[[edges]]
edge_id = "e034"
caller_symbol = "runJudge"
caller_file = "impl/p_spec_core/spec_axiom_validate/spec_axiom_validate.ts"
caller_line = 338
callee_symbol = "DomainPackRegistry"
callee_site = "spec_pack_port"
bond_id = "edge_spec_axiom_validate_to_spec_pack_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_spec_core/spec_pack_port/spec_pack_port.ts"
target_start_line = 21
target_end_line = 21

[[edges]]
edge_id = "e035"
caller_symbol = "runJudge"
caller_file = "impl/p_spec_core/spec_axiom_validate/spec_axiom_validate.ts"
caller_line = 338
callee_symbol = "ValidationResult"
callee_site = "ssot_rule_catalog"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_rule_catalog/ssot_rule_catalog.ts"
target_start_line = 51
target_end_line = 53

[[edges]]
edge_id = "e036"
caller_symbol = "runJudge"
caller_file = "impl/p_spec_core/spec_axiom_validate/spec_axiom_validate.ts"
caller_line = 343
callee_symbol = "CORE_RULES"
callee_site = "ssot_rule_catalog"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_ssot/ssot_rule_catalog/ssot_rule_catalog.ts"
target_start_line = 11
target_end_line = 24

[[edges]]
edge_id = "e037"
caller_symbol = "parseSpec"
caller_file = "impl/p_spec_core/spec_axiom_validate/spec_axiom_validate.ts"
caller_line = 355
callee_symbol = "JsonValue"
callee_site = "ssot_axiom_schema"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 3
target_end_line = 9

[[edges]]
edge_id = "e038"
caller_symbol = "parseSpec"
caller_file = "impl/p_spec_core/spec_axiom_validate/spec_axiom_validate.ts"
caller_line = 355
callee_symbol = "DomainPackRegistry"
callee_site = "spec_pack_port"
bond_id = "edge_spec_axiom_validate_to_spec_pack_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_spec_core/spec_pack_port/spec_pack_port.ts"
target_start_line = 21
target_end_line = 21

[[edges]]
edge_id = "e039"
caller_symbol = "parseSpec"
caller_file = "impl/p_spec_core/spec_axiom_validate/spec_axiom_validate.ts"
caller_line = 355
callee_symbol = "ParseResult"
callee_site = "spec_schema_bind"
bond_id = "edge_spec_axiom_validate_to_spec_schema_bind"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_spec_core/spec_schema_bind/spec_schema_bind.ts"
target_start_line = 11
target_end_line = 13

[[edges]]
edge_id = "e040"
caller_symbol = "describeAxioms"
caller_file = "impl/p_spec_core/spec_axiom_validate/spec_axiom_validate.ts"
caller_line = 359
callee_symbol = "DomainPackRegistry"
callee_site = "spec_pack_port"
bond_id = "edge_spec_axiom_validate_to_spec_pack_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_spec_core/spec_pack_port/spec_pack_port.ts"
target_start_line = 21
target_end_line = 21

[[edges]]
edge_id = "e041"
caller_symbol = "describeAxioms"
caller_file = "impl/p_spec_core/spec_axiom_validate/spec_axiom_validate.ts"
caller_line = 359
callee_symbol = "AxiomCatalog"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 140
target_end_line = 145

[[edges]]
edge_id = "e042"
caller_symbol = "describeAxioms"
caller_file = "impl/p_spec_core/spec_axiom_validate/spec_axiom_validate.ts"
caller_line = 369
callee_symbol = "JsonValue"
callee_site = "ssot_axiom_schema"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 3
target_end_line = 9

[[edges]]
edge_id = "e043"
caller_symbol = "describeAxioms"
caller_file = "impl/p_spec_core/spec_axiom_validate/spec_axiom_validate.ts"
caller_line = 370
callee_symbol = "CORE_RULES"
callee_site = "ssot_rule_catalog"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_ssot/ssot_rule_catalog/ssot_rule_catalog.ts"
target_start_line = 11
target_end_line = 24

[[edges]]
edge_id = "e044"
caller_symbol = "describeAxioms"
caller_file = "impl/p_spec_core/spec_axiom_validate/spec_axiom_validate.ts"
caller_line = 372
callee_symbol = "DEFAULT_DOMAIN_PACKS"
callee_site = "ssot_rule_catalog"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_ssot/ssot_rule_catalog/ssot_rule_catalog.ts"
target_start_line = 43
target_end_line = 43
