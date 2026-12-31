[header]
schema_version = "2.0"
trg_id = "trg_orch_scenario_load_001"
rg_ref = "proto/p_orchestrator/orch_scenario_load/orch_scenario_load.rg"
site_id = "orch_scenario_load"
law_rank = 0
lang = "ts"
source_digest = "sha256:66c7dd0445eaac2174e621e2d65c148071068449fc349a3303a200d547e3601b"

[[edges]]
edge_id = "e001"
caller_symbol = "resolveScenarios"
caller_file = "impl/p_orchestrator/orch_scenario_load/orch_scenario_load.ts"
caller_line = 30
callee_symbol = "ScenarioBank"
callee_site = "orch_scenario_port"
bond_id = "edge_orch_scenario_load_to_orch_scenario_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_orchestrator/orch_scenario_port/orch_scenario_port.ts"
target_start_line = 17
target_end_line = 20

[[edges]]
edge_id = "e002"
caller_symbol = "resolveScenarios"
caller_file = "impl/p_orchestrator/orch_scenario_load/orch_scenario_load.ts"
caller_line = 32
callee_symbol = "nngRaw"
callee_site = "nng"
bond_id = "edge_orch_scenario_load_to_orch_scenario_port"
resolution = "explicit"
mechanism = "static_data_bind"
target_file = "impl/p_orchestrator/orch_scenario_load/nng.json"
target_start_line = 1
target_end_line = 202

[[edges]]
edge_id = "e003"
caller_symbol = "resolveScenarios"
caller_file = "impl/p_orchestrator/orch_scenario_load/orch_scenario_load.ts"
caller_line = 32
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
caller_symbol = "resolveScenarios"
caller_file = "impl/p_orchestrator/orch_scenario_load/orch_scenario_load.ts"
caller_line = 33
callee_symbol = "baymardRaw"
callee_site = "baymard"
bond_id = "edge_orch_scenario_load_to_orch_scenario_port"
resolution = "explicit"
mechanism = "static_data_bind"
target_file = "impl/p_orchestrator/orch_scenario_load/baymard.json"
target_start_line = 1
target_end_line = 162

[[edges]]
edge_id = "e005"
caller_symbol = "resolveScenarios"
caller_file = "impl/p_orchestrator/orch_scenario_load/orch_scenario_load.ts"
caller_line = 33
callee_symbol = "StaticScenarioEntry"
callee_site = "ssot_scenario_query"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 140
target_end_line = 154

[[edges]]
edge_id = "e006"
caller_symbol = "resolveScenarios"
caller_file = "impl/p_orchestrator/orch_scenario_load/orch_scenario_load.ts"
caller_line = 34
callee_symbol = "carbonRaw"
callee_site = "carbon"
bond_id = "edge_orch_scenario_load_to_orch_scenario_port"
resolution = "explicit"
mechanism = "static_data_bind"
target_file = "impl/p_orchestrator/orch_scenario_load/carbon.json"
target_start_line = 1
target_end_line = 162

[[edges]]
edge_id = "e007"
caller_symbol = "resolveScenarios"
caller_file = "impl/p_orchestrator/orch_scenario_load/orch_scenario_load.ts"
caller_line = 34
callee_symbol = "StaticScenarioEntry"
callee_site = "ssot_scenario_query"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 140
target_end_line = 154

[[edges]]
edge_id = "e008"
caller_symbol = "resolveScenarios"
caller_file = "impl/p_orchestrator/orch_scenario_load/orch_scenario_load.ts"
caller_line = 35
callee_symbol = "walkthroughRaw"
callee_site = "walkthrough"
bond_id = "edge_orch_scenario_load_to_orch_scenario_port"
resolution = "explicit"
mechanism = "static_data_bind"
target_file = "impl/p_orchestrator/orch_scenario_load/walkthrough.json"
target_start_line = 1
target_end_line = 162

[[edges]]
edge_id = "e009"
caller_symbol = "resolveScenarios"
caller_file = "impl/p_orchestrator/orch_scenario_load/orch_scenario_load.ts"
caller_line = 35
callee_symbol = "StaticScenarioEntry"
callee_site = "ssot_scenario_query"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 140
target_end_line = 154

[[edges]]
edge_id = "e010"
caller_symbol = "resolveScenarios"
caller_file = "impl/p_orchestrator/orch_scenario_load/orch_scenario_load.ts"
caller_line = 37
callee_symbol = "combinatorialRaw"
callee_site = "combinatorial"
bond_id = "edge_orch_scenario_load_to_orch_scenario_port"
resolution = "explicit"
mechanism = "static_data_bind"
target_file = "impl/p_orchestrator/orch_scenario_load/combinatorial.json"
target_start_line = 1
target_end_line = 508

[[edges]]
edge_id = "e011"
caller_symbol = "resolveScenarios"
caller_file = "impl/p_orchestrator/orch_scenario_load/orch_scenario_load.ts"
caller_line = 37
callee_symbol = "CombinatorialMatrix"
callee_site = "ssot_scenario_query"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 132
target_end_line = 138

[[edges]]
edge_id = "e012"
caller_symbol = "resolveScenarios"
caller_file = "impl/p_orchestrator/orch_scenario_load/orch_scenario_load.ts"
caller_line = 40
callee_symbol = "ScenarioQuery"
callee_site = "ssot_scenario_query"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 69
target_end_line = 77

[[edges]]
edge_id = "e013"
caller_symbol = "resolveScenarios"
caller_file = "impl/p_orchestrator/orch_scenario_load/orch_scenario_load.ts"
caller_line = 40
callee_symbol = "ScenarioSet"
callee_site = "orch_scenario_port"
bond_id = "edge_orch_scenario_load_to_orch_scenario_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_orchestrator/orch_scenario_port/orch_scenario_port.ts"
target_start_line = 9
target_end_line = 9

[[edges]]
edge_id = "e014"
caller_symbol = "resolveScenarios"
caller_file = "impl/p_orchestrator/orch_scenario_load/orch_scenario_load.ts"
caller_line = 42
callee_symbol = "composeScenarios"
callee_site = "orch_scenario_compose"
bond_id = "edge_orch_scenario_load_to_orch_scenario_compose"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_orchestrator/orch_scenario_compose/orch_scenario_compose.ts"
target_start_line = 642
target_end_line = 717

[[edges]]
edge_id = "e015"
caller_symbol = "resolveScenarios"
caller_file = "impl/p_orchestrator/orch_scenario_load/orch_scenario_load.ts"
caller_line = 44
callee_symbol = "ScenarioQueryError"
callee_site = "orch_scenario_compose"
bond_id = "edge_orch_scenario_load_to_orch_scenario_compose"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_orchestrator/orch_scenario_compose/orch_scenario_compose.ts"
target_start_line = 23
target_end_line = 31
