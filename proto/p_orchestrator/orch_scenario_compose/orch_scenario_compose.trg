[header]
schema_version = "2.0"
trg_id = "trg_orch_scenario_compose_001"
rg_ref = "proto/p_orchestrator/orch_scenario_compose/orch_scenario_compose.rg"
site_id = "orch_scenario_compose"
law_rank = 0
lang = "ts"
source_digest = "sha256:f64b33eedafbeb98cf6a53fd177e001f55332f156e867053ff9e910b5f05ace9"

[[edges]]
edge_id = "e001"
caller_symbol = "composeScenarios"
caller_file = "impl/p_orchestrator/orch_scenario_compose/orch_scenario_compose.ts"
caller_line = 34
callee_symbol = "SCENARIO_QUERY_CATEGORIES"
callee_site = "ssot_scenario_query"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 11
target_end_line = 14

[[edges]]
edge_id = "e002"
caller_symbol = "composeScenarios"
caller_file = "impl/p_orchestrator/orch_scenario_compose/orch_scenario_compose.ts"
caller_line = 37
callee_symbol = "StaticScenarioCategory"
callee_site = "orch_scenario_port"
bond_id = "edge_orch_scenario_compose_to_orch_scenario_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_orchestrator/orch_scenario_port/orch_scenario_port.ts"
target_start_line = 11
target_end_line = 11

[[edges]]
edge_id = "e003"
caller_symbol = "composeScenarios"
caller_file = "impl/p_orchestrator/orch_scenario_compose/orch_scenario_compose.ts"
caller_line = 76
callee_symbol = "ScenarioQuery"
callee_site = "ssot_scenario_query"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 69
target_end_line = 77

[[edges]]
edge_id = "e004"
caller_symbol = "composeScenarios"
caller_file = "impl/p_orchestrator/orch_scenario_compose/orch_scenario_compose.ts"
caller_line = 77
callee_symbol = "ScenarioQueryCategory"
callee_site = "ssot_scenario_query"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 16
target_end_line = 16

[[edges]]
edge_id = "e005"
caller_symbol = "composeScenarios"
caller_file = "impl/p_orchestrator/orch_scenario_compose/orch_scenario_compose.ts"
caller_line = 96
callee_symbol = "HARD_MAX_SCENARIOS"
callee_site = "ssot_scenario_query"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 19
target_end_line = 19

[[edges]]
edge_id = "e006"
caller_symbol = "composeScenarios"
caller_file = "impl/p_orchestrator/orch_scenario_compose/orch_scenario_compose.ts"
caller_line = 100
callee_symbol = "HARD_MAX_SCENARIOS"
callee_site = "ssot_scenario_query"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 19
target_end_line = 19

[[edges]]
edge_id = "e007"
caller_symbol = "composeScenarios"
caller_file = "impl/p_orchestrator/orch_scenario_compose/orch_scenario_compose.ts"
caller_line = 123
callee_symbol = "DEFAULT_MAX_SCENARIOS"
callee_site = "ssot_scenario_query"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 18
target_end_line = 18

[[edges]]
edge_id = "e008"
caller_symbol = "composeScenarios"
caller_file = "impl/p_orchestrator/orch_scenario_compose/orch_scenario_compose.ts"
caller_line = 126
callee_symbol = "HARD_MAX_SCENARIOS"
callee_site = "ssot_scenario_query"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 19
target_end_line = 19

[[edges]]
edge_id = "e009"
caller_symbol = "composeScenarios"
caller_file = "impl/p_orchestrator/orch_scenario_compose/orch_scenario_compose.ts"
caller_line = 142
callee_symbol = "PageTraitKey"
callee_site = "ssot_scenario_query"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 33
target_end_line = 33

[[edges]]
edge_id = "e010"
caller_symbol = "composeScenarios"
caller_file = "impl/p_orchestrator/orch_scenario_compose/orch_scenario_compose.ts"
caller_line = 143
callee_symbol = "PageTraitKey"
callee_site = "ssot_scenario_query"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 33
target_end_line = 33

[[edges]]
edge_id = "e011"
caller_symbol = "composeScenarios"
caller_file = "impl/p_orchestrator/orch_scenario_compose/orch_scenario_compose.ts"
caller_line = 144
callee_symbol = "PageTraits"
callee_site = "ssot_scenario_query"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 35
target_end_line = 45

[[edges]]
edge_id = "e012"
caller_symbol = "composeScenarios"
caller_file = "impl/p_orchestrator/orch_scenario_compose/orch_scenario_compose.ts"
caller_line = 177
callee_symbol = "ScenarioAxes"
callee_site = "ssot_scenario_query"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 62
target_end_line = 67

[[edges]]
edge_id = "e013"
caller_symbol = "composeScenarios"
caller_file = "impl/p_orchestrator/orch_scenario_compose/orch_scenario_compose.ts"
caller_line = 178
callee_symbol = "ScenarioDimensions"
callee_site = "ssot_scenario_query"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 56
target_end_line = 60

[[edges]]
edge_id = "e014"
caller_symbol = "composeScenarios"
caller_file = "impl/p_orchestrator/orch_scenario_compose/orch_scenario_compose.ts"
caller_line = 229
callee_symbol = "StaticScenarioEntry"
callee_site = "ssot_scenario_query"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 140
target_end_line = 154

[[edges]]
edge_id = "e015"
caller_symbol = "composeScenarios"
caller_file = "impl/p_orchestrator/orch_scenario_compose/orch_scenario_compose.ts"
caller_line = 229
callee_symbol = "Scenario"
callee_site = "ssot_scenario_query"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 79
target_end_line = 89

[[edges]]
edge_id = "e016"
caller_symbol = "composeScenarios"
caller_file = "impl/p_orchestrator/orch_scenario_compose/orch_scenario_compose.ts"
caller_line = 243
callee_symbol = "RedlineRule"
callee_site = "ssot_scenario_query"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 114
target_end_line = 130

[[edges]]
edge_id = "e017"
caller_symbol = "composeScenarios"
caller_file = "impl/p_orchestrator/orch_scenario_compose/orch_scenario_compose.ts"
caller_line = 243
callee_symbol = "Scenario"
callee_site = "ssot_scenario_query"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 79
target_end_line = 89

[[edges]]
edge_id = "e018"
caller_symbol = "composeScenarios"
caller_file = "impl/p_orchestrator/orch_scenario_compose/orch_scenario_compose.ts"
caller_line = 263
callee_symbol = "StaticScenarioEntry"
callee_site = "ssot_scenario_query"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 140
target_end_line = 154

[[edges]]
edge_id = "e019"
caller_symbol = "composeScenarios"
caller_file = "impl/p_orchestrator/orch_scenario_compose/orch_scenario_compose.ts"
caller_line = 264
callee_symbol = "ScenarioQuery"
callee_site = "ssot_scenario_query"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 69
target_end_line = 77

[[edges]]
edge_id = "e020"
caller_symbol = "composeScenarios"
caller_file = "impl/p_orchestrator/orch_scenario_compose/orch_scenario_compose.ts"
caller_line = 267
callee_symbol = "Scenario"
callee_site = "ssot_scenario_query"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 79
target_end_line = 89

[[edges]]
edge_id = "e021"
caller_symbol = "composeScenarios"
caller_file = "impl/p_orchestrator/orch_scenario_compose/orch_scenario_compose.ts"
caller_line = 305
callee_symbol = "RedlineRule"
callee_site = "ssot_scenario_query"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 114
target_end_line = 130

[[edges]]
edge_id = "e022"
caller_symbol = "composeScenarios"
caller_file = "impl/p_orchestrator/orch_scenario_compose/orch_scenario_compose.ts"
caller_line = 306
callee_symbol = "ScenarioQuery"
callee_site = "ssot_scenario_query"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 69
target_end_line = 77

[[edges]]
edge_id = "e023"
caller_symbol = "composeScenarios"
caller_file = "impl/p_orchestrator/orch_scenario_compose/orch_scenario_compose.ts"
caller_line = 311
callee_symbol = "Scenario"
callee_site = "ssot_scenario_query"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 79
target_end_line = 89

[[edges]]
edge_id = "e024"
caller_symbol = "composeScenarios"
caller_file = "impl/p_orchestrator/orch_scenario_compose/orch_scenario_compose.ts"
caller_line = 372
callee_symbol = "GuidelineLens"
callee_site = "ssot_scenario_query"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 105
target_end_line = 112

[[edges]]
edge_id = "e025"
caller_symbol = "composeScenarios"
caller_file = "impl/p_orchestrator/orch_scenario_compose/orch_scenario_compose.ts"
caller_line = 374
callee_symbol = "GuidelineLens"
callee_site = "ssot_scenario_query"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 105
target_end_line = 112

[[edges]]
edge_id = "e026"
caller_symbol = "composeScenarios"
caller_file = "impl/p_orchestrator/orch_scenario_compose/orch_scenario_compose.ts"
caller_line = 376
callee_symbol = "GuidelineLens"
callee_site = "ssot_scenario_query"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 105
target_end_line = 112

[[edges]]
edge_id = "e027"
caller_symbol = "composeScenarios"
caller_file = "impl/p_orchestrator/orch_scenario_compose/orch_scenario_compose.ts"
caller_line = 406
callee_symbol = "FactorItem"
callee_site = "ssot_scenario_query"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 91
target_end_line = 103

[[edges]]
edge_id = "e028"
caller_symbol = "composeScenarios"
caller_file = "impl/p_orchestrator/orch_scenario_compose/orch_scenario_compose.ts"
caller_line = 407
callee_symbol = "FactorItem"
callee_site = "ssot_scenario_query"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 91
target_end_line = 103

[[edges]]
edge_id = "e029"
caller_symbol = "composeScenarios"
caller_file = "impl/p_orchestrator/orch_scenario_compose/orch_scenario_compose.ts"
caller_line = 408
callee_symbol = "FactorItem"
callee_site = "ssot_scenario_query"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 91
target_end_line = 103

[[edges]]
edge_id = "e030"
caller_symbol = "composeScenarios"
caller_file = "impl/p_orchestrator/orch_scenario_compose/orch_scenario_compose.ts"
caller_line = 409
callee_symbol = "GuidelineLens"
callee_site = "ssot_scenario_query"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 105
target_end_line = 112

[[edges]]
edge_id = "e031"
caller_symbol = "composeScenarios"
caller_file = "impl/p_orchestrator/orch_scenario_compose/orch_scenario_compose.ts"
caller_line = 410
callee_symbol = "Scenario"
callee_site = "ssot_scenario_query"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 79
target_end_line = 89

[[edges]]
edge_id = "e032"
caller_symbol = "composeScenarios"
caller_file = "impl/p_orchestrator/orch_scenario_compose/orch_scenario_compose.ts"
caller_line = 439
callee_symbol = "ScenarioBank"
callee_site = "orch_scenario_port"
bond_id = "edge_orch_scenario_compose_to_orch_scenario_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_orchestrator/orch_scenario_port/orch_scenario_port.ts"
target_start_line = 17
target_end_line = 20

[[edges]]
edge_id = "e033"
caller_symbol = "composeScenarios"
caller_file = "impl/p_orchestrator/orch_scenario_compose/orch_scenario_compose.ts"
caller_line = 440
callee_symbol = "ScenarioQuery"
callee_site = "ssot_scenario_query"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 69
target_end_line = 77

[[edges]]
edge_id = "e034"
caller_symbol = "composeScenarios"
caller_file = "impl/p_orchestrator/orch_scenario_compose/orch_scenario_compose.ts"
caller_line = 446
callee_symbol = "Scenario"
callee_site = "ssot_scenario_query"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 79
target_end_line = 89

[[edges]]
edge_id = "e035"
caller_symbol = "composeScenarios"
caller_file = "impl/p_orchestrator/orch_scenario_compose/orch_scenario_compose.ts"
caller_line = 475
callee_symbol = "FactorItem"
callee_site = "ssot_scenario_query"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 91
target_end_line = 103

[[edges]]
edge_id = "e036"
caller_symbol = "composeScenarios"
caller_file = "impl/p_orchestrator/orch_scenario_compose/orch_scenario_compose.ts"
caller_line = 476
callee_symbol = "FactorItem"
callee_site = "ssot_scenario_query"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 91
target_end_line = 103

[[edges]]
edge_id = "e037"
caller_symbol = "composeScenarios"
caller_file = "impl/p_orchestrator/orch_scenario_compose/orch_scenario_compose.ts"
caller_line = 477
callee_symbol = "FactorItem"
callee_site = "ssot_scenario_query"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 91
target_end_line = 103

[[edges]]
edge_id = "e038"
caller_symbol = "composeScenarios"
caller_file = "impl/p_orchestrator/orch_scenario_compose/orch_scenario_compose.ts"
caller_line = 515
callee_symbol = "Scenario"
callee_site = "ssot_scenario_query"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 79
target_end_line = 89

[[edges]]
edge_id = "e039"
caller_symbol = "composeScenarios"
caller_file = "impl/p_orchestrator/orch_scenario_compose/orch_scenario_compose.ts"
caller_line = 583
callee_symbol = "Scenario"
callee_site = "ssot_scenario_query"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 79
target_end_line = 89

[[edges]]
edge_id = "e040"
caller_symbol = "composeScenarios"
caller_file = "impl/p_orchestrator/orch_scenario_compose/orch_scenario_compose.ts"
caller_line = 585
callee_symbol = "Scenario"
callee_site = "ssot_scenario_query"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 79
target_end_line = 89

[[edges]]
edge_id = "e041"
caller_symbol = "composeScenarios"
caller_file = "impl/p_orchestrator/orch_scenario_compose/orch_scenario_compose.ts"
caller_line = 587
callee_symbol = "Scenario"
callee_site = "ssot_scenario_query"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 79
target_end_line = 89

[[edges]]
edge_id = "e042"
caller_symbol = "composeScenarios"
caller_file = "impl/p_orchestrator/orch_scenario_compose/orch_scenario_compose.ts"
caller_line = 602
callee_symbol = "ScenarioBank"
callee_site = "orch_scenario_port"
bond_id = "edge_orch_scenario_compose_to_orch_scenario_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_orchestrator/orch_scenario_port/orch_scenario_port.ts"
target_start_line = 17
target_end_line = 20

[[edges]]
edge_id = "e043"
caller_symbol = "composeScenarios"
caller_file = "impl/p_orchestrator/orch_scenario_compose/orch_scenario_compose.ts"
caller_line = 603
callee_symbol = "ScenarioQuery"
callee_site = "ssot_scenario_query"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 69
target_end_line = 77

[[edges]]
edge_id = "e044"
caller_symbol = "composeScenarios"
caller_file = "impl/p_orchestrator/orch_scenario_compose/orch_scenario_compose.ts"
caller_line = 607
callee_symbol = "Scenario"
callee_site = "ssot_scenario_query"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 79
target_end_line = 89

[[edges]]
edge_id = "e045"
caller_symbol = "composeScenarios"
caller_file = "impl/p_orchestrator/orch_scenario_compose/orch_scenario_compose.ts"
caller_line = 615
callee_symbol = "Scenario"
callee_site = "ssot_scenario_query"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 79
target_end_line = 89

[[edges]]
edge_id = "e046"
caller_symbol = "composeScenarios"
caller_file = "impl/p_orchestrator/orch_scenario_compose/orch_scenario_compose.ts"
caller_line = 643
callee_symbol = "ScenarioBank"
callee_site = "orch_scenario_port"
bond_id = "edge_orch_scenario_compose_to_orch_scenario_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_orchestrator/orch_scenario_port/orch_scenario_port.ts"
target_start_line = 17
target_end_line = 20

[[edges]]
edge_id = "e047"
caller_symbol = "composeScenarios"
caller_file = "impl/p_orchestrator/orch_scenario_compose/orch_scenario_compose.ts"
caller_line = 644
callee_symbol = "ScenarioQuery"
callee_site = "ssot_scenario_query"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 69
target_end_line = 77

[[edges]]
edge_id = "e048"
caller_symbol = "composeScenarios"
caller_file = "impl/p_orchestrator/orch_scenario_compose/orch_scenario_compose.ts"
caller_line = 645
callee_symbol = "ScenarioSet"
callee_site = "orch_scenario_port"
bond_id = "edge_orch_scenario_compose_to_orch_scenario_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_orchestrator/orch_scenario_port/orch_scenario_port.ts"
target_start_line = 9
target_end_line = 9
