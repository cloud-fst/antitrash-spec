[header]
schema_version = "2.0"
trg_id = "trg_orch_scenario_port_001"
rg_ref = "proto/p_orchestrator/orch_scenario_port/orch_scenario_port.rg"
site_id = "orch_scenario_port"
law_rank = 0
lang = "ts"
source_digest = "sha256:293788aa0bc805ac8a78b5c7e96cb908d81748f40ba8ca1890ed22e68bd806b4"

[[edges]]
edge_id = "e001"
caller_symbol = "ScenarioSet"
caller_file = "impl/p_orchestrator/orch_scenario_port/orch_scenario_port.ts"
caller_line = 9
callee_symbol = "Scenario"
callee_site = "ssot_scenario_query"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 79
target_end_line = 89

[[edges]]
edge_id = "e002"
caller_symbol = "StaticScenarioCategory"
caller_file = "impl/p_orchestrator/orch_scenario_port/orch_scenario_port.ts"
caller_line = 11
callee_symbol = "ScenarioCategory"
callee_site = "ssot_scenario_query"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 9
target_end_line = 9

[[edges]]
edge_id = "e003"
caller_symbol = "StaticScenarioBank"
caller_file = "impl/p_orchestrator/orch_scenario_port/orch_scenario_port.ts"
caller_line = 14
callee_symbol = "StaticScenarioEntry"
callee_site = "ssot_scenario_query"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 140
target_end_line = 154

[[edges]]
edge_id = "e004"
caller_symbol = "ScenarioBank"
caller_file = "impl/p_orchestrator/orch_scenario_port/orch_scenario_port.ts"
caller_line = 19
callee_symbol = "CombinatorialMatrix"
callee_site = "ssot_scenario_query"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 132
target_end_line = 138

[[edges]]
edge_id = "e005"
caller_symbol = "ResolveScenarios"
caller_file = "impl/p_orchestrator/orch_scenario_port/orch_scenario_port.ts"
caller_line = 22
callee_symbol = "ScenarioQuery"
callee_site = "ssot_scenario_query"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 69
target_end_line = 77

[[edges]]
edge_id = "e006"
caller_symbol = "ComposeScenarios"
caller_file = "impl/p_orchestrator/orch_scenario_port/orch_scenario_port.ts"
caller_line = 26
callee_symbol = "ScenarioQuery"
callee_site = "ssot_scenario_query"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 69
target_end_line = 77
