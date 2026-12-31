[header]
schema_version = "2.0"
trg_id = "trg_orch_plane_compose_001"
rg_ref = "proto/p_orchestrator/orch_plane_compose/orch_plane_compose.rg"
site_id = "orch_plane_compose"
law_rank = 0
lang = "ts"
source_digest = "sha256:739d4dc7bdd8cbfdd9019d77767af476a80ab232efdb18bcd3e3ed10ca33bb17"

[[edges]]
edge_id = "e001"
caller_symbol = "resolvePageScenarios"
caller_file = "impl/p_orchestrator/orch_plane_compose/orch_plane_compose.ts"
caller_line = 18
callee_symbol = "DispatcherDeps"
callee_site = "orch_pipeline_port"
bond_id = "edge_orch_plane_compose_to_orch_pipeline_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_orchestrator/orch_pipeline_port/orch_pipeline_port.ts"
target_start_line = 41
target_end_line = 41

[[edges]]
edge_id = "e002"
caller_symbol = "resolvePageScenarios"
caller_file = "impl/p_orchestrator/orch_plane_compose/orch_plane_compose.ts"
caller_line = 19
callee_symbol = "loadLoopSkillPack"
callee_site = "orch_skill_load"
bond_id = "edge_orch_plane_compose_to_orch_skill_load"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_orchestrator/orch_skill_load/orch_skill_load.ts"
target_start_line = 93
target_end_line = 93

[[edges]]
edge_id = "e003"
caller_symbol = "resolvePageScenarios"
caller_file = "impl/p_orchestrator/orch_plane_compose/orch_plane_compose.ts"
caller_line = 20
callee_symbol = "resolveScenarios"
callee_site = "orch_scenario_load"
bond_id = "edge_orch_plane_compose_to_orch_scenario_load"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_orchestrator/orch_scenario_load/orch_scenario_load.ts"
target_start_line = 40
target_end_line = 49

[[edges]]
edge_id = "e004"
caller_symbol = "resolvePageScenarios"
caller_file = "impl/p_orchestrator/orch_plane_compose/orch_plane_compose.ts"
caller_line = 21
callee_symbol = "assemblePrompt"
callee_site = "orch_prompt_assemble"
bond_id = "edge_orch_plane_compose_to_orch_prompt_assemble"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_orchestrator/orch_prompt_assemble/orch_prompt_assemble.ts"
target_start_line = 73
target_end_line = 84

[[edges]]
edge_id = "e005"
caller_symbol = "resolvePageScenarios"
caller_file = "impl/p_orchestrator/orch_plane_compose/orch_plane_compose.ts"
caller_line = 22
callee_symbol = "forwardInvokeStructured"
callee_site = "orch_gateway_forward"
bond_id = "@P_conn_orchestrator_llm_gateway"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/connectors/p_conn_orchestrator_llm_gateway/orch_gateway_forward/orch_gateway_forward.ts"
target_start_line = 6
target_end_line = 8

[[edges]]
edge_id = "e006"
caller_symbol = "resolvePageScenarios"
caller_file = "impl/p_orchestrator/orch_plane_compose/orch_plane_compose.ts"
caller_line = 23
callee_symbol = "forwardValidateSpec"
callee_site = "orch_core_forward"
bond_id = "@P_conn_orchestrator_spec_core"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/connectors/p_conn_orchestrator_spec_core/orch_core_forward/orch_core_forward.ts"
target_start_line = 6
target_end_line = 8

[[edges]]
edge_id = "e007"
caller_symbol = "resolvePageScenarios"
caller_file = "impl/p_orchestrator/orch_plane_compose/orch_plane_compose.ts"
caller_line = 24
callee_symbol = "forwardGetAxiomCatalog"
callee_site = "orch_core_forward"
bond_id = "@P_conn_orchestrator_spec_core"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/connectors/p_conn_orchestrator_spec_core/orch_core_forward/orch_core_forward.ts"
target_start_line = 10
target_end_line = 12

[[edges]]
edge_id = "e008"
caller_symbol = "resolvePageScenarios"
caller_file = "impl/p_orchestrator/orch_plane_compose/orch_plane_compose.ts"
caller_line = 25
callee_symbol = "forwardGetPage"
callee_site = "orch_core_forward"
bond_id = "@P_conn_orchestrator_spec_core"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/connectors/p_conn_orchestrator_spec_core/orch_core_forward/orch_core_forward.ts"
target_start_line = 14
target_end_line = 16

[[edges]]
edge_id = "e009"
caller_symbol = "resolvePageScenarios"
caller_file = "impl/p_orchestrator/orch_plane_compose/orch_plane_compose.ts"
caller_line = 26
callee_symbol = "forwardSaveCandidate"
callee_site = "orch_core_forward"
bond_id = "@P_conn_orchestrator_spec_core"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/connectors/p_conn_orchestrator_spec_core/orch_core_forward/orch_core_forward.ts"
target_start_line = 18
target_end_line = 20

[[edges]]
edge_id = "e010"
caller_symbol = "resolvePageScenarios"
caller_file = "impl/p_orchestrator/orch_plane_compose/orch_plane_compose.ts"
caller_line = 27
callee_symbol = "forwardDiffSpecs"
callee_site = "orch_core_forward"
bond_id = "@P_conn_orchestrator_spec_core"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/connectors/p_conn_orchestrator_spec_core/orch_core_forward/orch_core_forward.ts"
target_start_line = 22
target_end_line = 24

[[edges]]
edge_id = "e011"
caller_symbol = "proposeStory"
caller_file = "impl/p_orchestrator/orch_plane_compose/orch_plane_compose.ts"
caller_line = 30
callee_symbol = "createRunStore"
callee_site = "orch_run_store"
bond_id = "edge_orch_plane_compose_to_orch_run_store"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_orchestrator/orch_run_store/orch_run_store.ts"
target_start_line = 37
target_end_line = 63

[[edges]]
edge_id = "e012"
caller_symbol = "proposeStory"
caller_file = "impl/p_orchestrator/orch_plane_compose/orch_plane_compose.ts"
caller_line = 31
callee_symbol = "RunDispatcher"
callee_site = "orch_run_port"
bond_id = "edge_orch_plane_compose_to_orch_run_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_orchestrator/orch_run_port/orch_run_port.ts"
target_start_line = 49
target_end_line = 55

[[edges]]
edge_id = "e013"
caller_symbol = "proposeStory"
caller_file = "impl/p_orchestrator/orch_plane_compose/orch_plane_compose.ts"
caller_line = 31
callee_symbol = "createRunDispatcher"
callee_site = "orch_run_dispatch"
bond_id = "edge_orch_plane_compose_to_orch_run_dispatch"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_orchestrator/orch_run_dispatch/orch_run_dispatch.ts"
target_start_line = 64
target_end_line = 497

[[edges]]
edge_id = "e014"
caller_symbol = "proposeStory"
caller_file = "impl/p_orchestrator/orch_plane_compose/orch_plane_compose.ts"
caller_line = 31
callee_symbol = "writeRoundSnapshot"
callee_site = "orch_snapshot_write"
bond_id = "edge_orch_plane_compose_to_orch_snapshot_write"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_orchestrator/orch_snapshot_write/orch_snapshot_write.ts"
target_start_line = 49
target_end_line = 81

[[edges]]
edge_id = "e015"
caller_symbol = "proposeStory"
caller_file = "impl/p_orchestrator/orch_plane_compose/orch_plane_compose.ts"
caller_line = 33
callee_symbol = "ProposeCall"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 34
target_end_line = 37

[[edges]]
edge_id = "e016"
caller_symbol = "proposeStory"
caller_file = "impl/p_orchestrator/orch_plane_compose/orch_plane_compose.ts"
caller_line = 33
callee_symbol = "ProposeResult"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 124
target_end_line = 133

[[edges]]
edge_id = "e017"
caller_symbol = "startRun"
caller_file = "impl/p_orchestrator/orch_plane_compose/orch_plane_compose.ts"
caller_line = 37
callee_symbol = "StartRunCall"
callee_site = "ssot_run_state"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 112
target_end_line = 119

[[edges]]
edge_id = "e018"
caller_symbol = "startRun"
caller_file = "impl/p_orchestrator/orch_plane_compose/orch_plane_compose.ts"
caller_line = 37
callee_symbol = "StartRunResult"
callee_site = "ssot_run_state"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 121
target_end_line = 127

[[edges]]
edge_id = "e019"
caller_symbol = "getRun"
caller_file = "impl/p_orchestrator/orch_plane_compose/orch_plane_compose.ts"
caller_line = 41
callee_symbol = "GetRunCall"
callee_site = "ssot_run_state"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 129
target_end_line = 132

[[edges]]
edge_id = "e020"
caller_symbol = "getRun"
caller_file = "impl/p_orchestrator/orch_plane_compose/orch_plane_compose.ts"
caller_line = 41
callee_symbol = "RunStatusResult"
callee_site = "ssot_run_state"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 142
target_end_line = 144

[[edges]]
edge_id = "e021"
caller_symbol = "resumeRun"
caller_file = "impl/p_orchestrator/orch_plane_compose/orch_plane_compose.ts"
caller_line = 45
callee_symbol = "ResumeRunCall"
callee_site = "ssot_run_state"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 134
target_end_line = 140

[[edges]]
edge_id = "e022"
caller_symbol = "resumeRun"
caller_file = "impl/p_orchestrator/orch_plane_compose/orch_plane_compose.ts"
caller_line = 45
callee_symbol = "RunStatusResult"
callee_site = "ssot_run_state"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 142
target_end_line = 144

[[edges]]
edge_id = "e023"
caller_symbol = "recordExternalRound"
caller_file = "impl/p_orchestrator/orch_plane_compose/orch_plane_compose.ts"
caller_line = 49
callee_symbol = "RecordRoundCall"
callee_site = "ssot_run_state"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 165
target_end_line = 170

[[edges]]
edge_id = "e024"
caller_symbol = "recordExternalRound"
caller_file = "impl/p_orchestrator/orch_plane_compose/orch_plane_compose.ts"
caller_line = 49
callee_symbol = "RecordRoundResult"
callee_site = "ssot_run_state"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 172
target_end_line = 184

[[edges]]
edge_id = "e025"
caller_symbol = "listScenarios"
caller_file = "impl/p_orchestrator/orch_plane_compose/orch_plane_compose.ts"
caller_line = 53
callee_symbol = "ScenarioQuery"
callee_site = "ssot_scenario_query"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 69
target_end_line = 77

[[edges]]
edge_id = "e026"
caller_symbol = "listScenarios"
caller_file = "impl/p_orchestrator/orch_plane_compose/orch_plane_compose.ts"
caller_line = 53
callee_symbol = "ScenarioListResult"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 190
target_end_line = 190

[[edges]]
edge_id = "e027"
caller_symbol = "listScenarios"
caller_file = "impl/p_orchestrator/orch_plane_compose/orch_plane_compose.ts"
caller_line = 55
callee_symbol = "resolveScenarios"
callee_site = "orch_scenario_load"
bond_id = "edge_orch_plane_compose_to_orch_scenario_load"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_orchestrator/orch_scenario_load/orch_scenario_load.ts"
target_start_line = 40
target_end_line = 49

[[edges]]
edge_id = "e028"
caller_symbol = "listScenarios"
caller_file = "impl/p_orchestrator/orch_plane_compose/orch_plane_compose.ts"
caller_line = 57
callee_symbol = "ScenarioError"
callee_site = "orch_scenario_load"
bond_id = "edge_orch_plane_compose_to_orch_scenario_load"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_orchestrator/orch_scenario_load/orch_scenario_load.ts"
target_start_line = 20
target_end_line = 28

[[edges]]
edge_id = "e029"
caller_symbol = "resolvePageScenarios"
caller_file = "impl/p_orchestrator/orch_plane_compose/orch_plane_compose.ts"
caller_line = 62
callee_symbol = "ResolvePageScenariosCall"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 192
target_end_line = 200

[[edges]]
edge_id = "e030"
caller_symbol = "resolvePageScenarios"
caller_file = "impl/p_orchestrator/orch_plane_compose/orch_plane_compose.ts"
caller_line = 62
callee_symbol = "extractPageTraits"
callee_site = "orch_pipeline_run"
bond_id = "edge_orch_plane_compose_to_orch_pipeline_run"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_orchestrator/orch_pipeline_run/orch_pipeline_run.ts"
target_start_line = 68
target_end_line = 188

[[edges]]
edge_id = "e031"
caller_symbol = "resolvePageScenarios"
caller_file = "impl/p_orchestrator/orch_plane_compose/orch_plane_compose.ts"
caller_line = 66
callee_symbol = "extractPageTraits"
callee_site = "orch_pipeline_run"
bond_id = "edge_orch_plane_compose_to_orch_pipeline_run"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_orchestrator/orch_pipeline_run/orch_pipeline_run.ts"
target_start_line = 68
target_end_line = 188

[[edges]]
edge_id = "e032"
caller_symbol = "resolvePageScenarios"
caller_file = "impl/p_orchestrator/orch_plane_compose/orch_plane_compose.ts"
caller_line = 69
callee_symbol = "ResolvePageScenariosCall"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 192
target_end_line = 200

[[edges]]
edge_id = "e033"
caller_symbol = "resolvePageScenarios"
caller_file = "impl/p_orchestrator/orch_plane_compose/orch_plane_compose.ts"
caller_line = 69
callee_symbol = "ResolvePageScenariosResult"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 202
target_end_line = 210

[[edges]]
edge_id = "e034"
caller_symbol = "resolvePageScenarios"
caller_file = "impl/p_orchestrator/orch_plane_compose/orch_plane_compose.ts"
caller_line = 74
callee_symbol = "ResolvePageScenariosCall"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 192
target_end_line = 200

[[edges]]
edge_id = "e035"
caller_symbol = "resolvePageScenarios"
caller_file = "impl/p_orchestrator/orch_plane_compose/orch_plane_compose.ts"
caller_line = 78
callee_symbol = "extractPageTraits"
callee_site = "orch_pipeline_run"
bond_id = "edge_orch_plane_compose_to_orch_pipeline_run"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_orchestrator/orch_pipeline_run/orch_pipeline_run.ts"
target_start_line = 68
target_end_line = 188

[[edges]]
edge_id = "e036"
caller_symbol = "resolvePageScenarios"
caller_file = "impl/p_orchestrator/orch_plane_compose/orch_plane_compose.ts"
caller_line = 79
callee_symbol = "extractPageTraits"
callee_site = "orch_pipeline_run"
bond_id = "edge_orch_plane_compose_to_orch_pipeline_run"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_orchestrator/orch_pipeline_run/orch_pipeline_run.ts"
target_start_line = 68
target_end_line = 188

[[edges]]
edge_id = "e037"
caller_symbol = "resolvePageScenarios"
caller_file = "impl/p_orchestrator/orch_plane_compose/orch_plane_compose.ts"
caller_line = 80
callee_symbol = "HARD_MAX_SCENARIOS"
callee_site = "ssot_scenario_query"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 19
target_end_line = 19

[[edges]]
edge_id = "e038"
caller_symbol = "resolvePageScenarios"
caller_file = "impl/p_orchestrator/orch_plane_compose/orch_plane_compose.ts"
caller_line = 80
callee_symbol = "DEFAULT_MAX_SCENARIOS"
callee_site = "ssot_scenario_query"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 18
target_end_line = 18

[[edges]]
edge_id = "e039"
caller_symbol = "resolvePageScenarios"
caller_file = "impl/p_orchestrator/orch_plane_compose/orch_plane_compose.ts"
caller_line = 81
callee_symbol = "resolveScenarios"
callee_site = "orch_scenario_load"
bond_id = "edge_orch_plane_compose_to_orch_scenario_load"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_orchestrator/orch_scenario_load/orch_scenario_load.ts"
target_start_line = 40
target_end_line = 49

[[edges]]
edge_id = "e040"
caller_symbol = "resolvePageScenarios"
caller_file = "impl/p_orchestrator/orch_plane_compose/orch_plane_compose.ts"
caller_line = 90
callee_symbol = "ScenarioError"
callee_site = "orch_scenario_load"
bond_id = "edge_orch_plane_compose_to_orch_scenario_load"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_orchestrator/orch_scenario_load/orch_scenario_load.ts"
target_start_line = 20
target_end_line = 28
