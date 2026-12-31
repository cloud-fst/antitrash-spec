[header]
schema_version = "2.0"
trg_id = "trg_ssot_mcp_contract_001"
rg_ref = "proto/p_ssot/ssot_mcp_contract/ssot_mcp_contract.rg"
site_id = "ssot_mcp_contract"
law_rank = 0
lang = "ts"
source_digest = "sha256:1cf86ea8eb5619302750e916ea01847f2a6797cbfdeaaa227034715f5b8fbe84"

[[edges]]
edge_id = "e001"
caller_symbol = "Failure"
caller_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
caller_line = 43
callee_symbol = "Violation"
callee_site = "ssot_rule_catalog"
bond_id = "edge_ssot_mcp_contract_to_ssot_rule_catalog"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_rule_catalog/ssot_rule_catalog.ts"
target_start_line = 45
target_end_line = 49

[[edges]]
edge_id = "e002"
caller_symbol = "DiffEntry"
caller_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
caller_line = 49
callee_symbol = "JsonValue"
callee_site = "ssot_axiom_schema"
bond_id = "edge_ssot_mcp_contract_to_ssot_axiom_schema"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 3
target_end_line = 9

[[edges]]
edge_id = "e003"
caller_symbol = "DiffEntry"
caller_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
caller_line = 50
callee_symbol = "JsonValue"
callee_site = "ssot_axiom_schema"
bond_id = "edge_ssot_mcp_contract_to_ssot_axiom_schema"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 3
target_end_line = 9

[[edges]]
edge_id = "e004"
caller_symbol = "DiffCall"
caller_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
caller_line = 64
callee_symbol = "JsonValue"
callee_site = "ssot_axiom_schema"
bond_id = "edge_ssot_mcp_contract_to_ssot_axiom_schema"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 3
target_end_line = 9

[[edges]]
edge_id = "e005"
caller_symbol = "DiffCall"
caller_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
caller_line = 65
callee_symbol = "JsonValue"
callee_site = "ssot_axiom_schema"
bond_id = "edge_ssot_mcp_contract_to_ssot_axiom_schema"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 3
target_end_line = 9

[[edges]]
edge_id = "e006"
caller_symbol = "FlowGap"
caller_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
caller_line = 70
callee_symbol = "GapKind"
callee_site = "ssot_scenario_query"
bond_id = "edge_ssot_mcp_contract_to_ssot_scenario_query"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 54
target_end_line = 54

[[edges]]
edge_id = "e007"
caller_symbol = "RoundAudit"
caller_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
caller_line = 85
callee_symbol = "LoopRole"
callee_site = "ssot_invoke_contract"
bond_id = "edge_ssot_mcp_contract_to_ssot_invoke_contract"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_invoke_contract/ssot_invoke_contract.ts"
target_start_line = 6
target_end_line = 6

[[edges]]
edge_id = "e008"
caller_symbol = "RoundAudit"
caller_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
caller_line = 85
callee_symbol = "TokenUsage"
callee_site = "ssot_invoke_contract"
bond_id = "edge_ssot_mcp_contract_to_ssot_invoke_contract"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_invoke_contract/ssot_invoke_contract.ts"
target_start_line = 8
target_end_line = 11

[[edges]]
edge_id = "e009"
caller_symbol = "RoundAudit"
caller_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
caller_line = 87
callee_symbol = "Violation"
callee_site = "ssot_rule_catalog"
bond_id = "edge_ssot_mcp_contract_to_ssot_rule_catalog"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_rule_catalog/ssot_rule_catalog.ts"
target_start_line = 45
target_end_line = 49

[[edges]]
edge_id = "e010"
caller_symbol = "StoredSpec"
caller_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
caller_line = 100
callee_symbol = "LivingSpec"
callee_site = "ssot_axiom_schema"
bond_id = "edge_ssot_mcp_contract_to_ssot_axiom_schema"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 160
target_end_line = 167

[[edges]]
edge_id = "e011"
caller_symbol = "CandidateInput"
caller_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
caller_line = 107
callee_symbol = "JsonValue"
callee_site = "ssot_axiom_schema"
bond_id = "edge_ssot_mcp_contract_to_ssot_axiom_schema"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 3
target_end_line = 9

[[edges]]
edge_id = "e012"
caller_symbol = "CandidateRecord"
caller_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
caller_line = 117
callee_symbol = "LivingSpec"
callee_site = "ssot_axiom_schema"
bond_id = "edge_ssot_mcp_contract_to_ssot_axiom_schema"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 160
target_end_line = 167

[[edges]]
edge_id = "e013"
caller_symbol = "ProposeResult"
caller_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
caller_line = 131
callee_symbol = "JsonValue"
callee_site = "ssot_axiom_schema"
bond_id = "edge_ssot_mcp_contract_to_ssot_axiom_schema"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 3
target_end_line = 9

[[edges]]
edge_id = "e014"
caller_symbol = "ValidateCall"
caller_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
caller_line = 136
callee_symbol = "JsonValue"
callee_site = "ssot_axiom_schema"
bond_id = "edge_ssot_mcp_contract_to_ssot_axiom_schema"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 3
target_end_line = 9

[[edges]]
edge_id = "e015"
caller_symbol = "AxiomCatalog"
caller_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
caller_line = 141
callee_symbol = "JsonValue"
callee_site = "ssot_axiom_schema"
bond_id = "edge_ssot_mcp_contract_to_ssot_axiom_schema"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 3
target_end_line = 9

[[edges]]
edge_id = "e016"
caller_symbol = "AxiomCatalog"
caller_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
caller_line = 142
callee_symbol = "RuleDescriptor"
callee_site = "ssot_rule_catalog"
bond_id = "edge_ssot_mcp_contract_to_ssot_rule_catalog"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_rule_catalog/ssot_rule_catalog.ts"
target_start_line = 5
target_end_line = 9

[[edges]]
edge_id = "e017"
caller_symbol = "AxiomCatalog"
caller_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
caller_line = 143
callee_symbol = "RuleDescriptor"
callee_site = "ssot_rule_catalog"
bond_id = "edge_ssot_mcp_contract_to_ssot_rule_catalog"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_rule_catalog/ssot_rule_catalog.ts"
target_start_line = 5
target_end_line = 9

[[edges]]
edge_id = "e018"
caller_symbol = "RenderCall"
caller_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
caller_line = 150
callee_symbol = "JsonValue"
callee_site = "ssot_axiom_schema"
bond_id = "edge_ssot_mcp_contract_to_ssot_axiom_schema"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 3
target_end_line = 9

[[edges]]
edge_id = "e019"
caller_symbol = "ScenarioListResult"
caller_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
caller_line = 190
callee_symbol = "Scenario"
callee_site = "ssot_scenario_query"
bond_id = "edge_ssot_mcp_contract_to_ssot_scenario_query"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 79
target_end_line = 89

[[edges]]
edge_id = "e020"
caller_symbol = "ResolvePageScenariosCall"
caller_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
caller_line = 195
callee_symbol = "JsonValue"
callee_site = "ssot_axiom_schema"
bond_id = "edge_ssot_mcp_contract_to_ssot_axiom_schema"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 3
target_end_line = 9

[[edges]]
edge_id = "e021"
caller_symbol = "ResolvePageScenariosCall"
caller_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
caller_line = 196
callee_symbol = "JsonValue"
callee_site = "ssot_axiom_schema"
bond_id = "edge_ssot_mcp_contract_to_ssot_axiom_schema"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 3
target_end_line = 9

[[edges]]
edge_id = "e022"
caller_symbol = "ResolvePageScenariosResult"
caller_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
caller_line = 207
callee_symbol = "PageTraits"
callee_site = "ssot_scenario_query"
bond_id = "edge_ssot_mcp_contract_to_ssot_scenario_query"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 35
target_end_line = 45

[[edges]]
edge_id = "e023"
caller_symbol = "ResolvePageScenariosResult"
caller_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
caller_line = 208
callee_symbol = "Scenario"
callee_site = "ssot_scenario_query"
bond_id = "edge_ssot_mcp_contract_to_ssot_scenario_query"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 79
target_end_line = 89
