[header]
schema_version = "2.0"
trg_id = "trg_mcp_orch_forward_001"
rg_ref = "proto/connectors/p_conn_mcp_entry_orchestrator/mcp_orch_forward/mcp_orch_forward.rg"
site_id = "mcp_orch_forward"
law_rank = 0
lang = "ts"
source_digest = "sha256:2c9b25531fcaae2bfc36e5d90c7257890fe23c9b0c555089694dcac7bd5cac63"

[[edges]]
edge_id = "e001"
caller_symbol = "forwardProposeStory"
caller_file = "impl/connectors/p_conn_mcp_entry_orchestrator/mcp_orch_forward/mcp_orch_forward.ts"
caller_line = 22
callee_symbol = "ProposeStoryCall"
callee_site = "mcp_orch_project"
bond_id = "edge_mcp_orch_forward_to_mcp_orch_project"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/connectors/p_conn_mcp_entry_orchestrator/mcp_orch_project/mcp_orch_project.ts"
target_start_line = 15
target_end_line = 15

[[edges]]
edge_id = "e002"
caller_symbol = "forwardProposeStory"
caller_file = "impl/connectors/p_conn_mcp_entry_orchestrator/mcp_orch_forward/mcp_orch_forward.ts"
caller_line = 22
callee_symbol = "ProposeStoryReply"
callee_site = "mcp_orch_project"
bond_id = "edge_mcp_orch_forward_to_mcp_orch_project"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/connectors/p_conn_mcp_entry_orchestrator/mcp_orch_project/mcp_orch_project.ts"
target_start_line = 16
target_end_line = 16

[[edges]]
edge_id = "e003"
caller_symbol = "forwardProposeStory"
caller_file = "impl/connectors/p_conn_mcp_entry_orchestrator/mcp_orch_forward/mcp_orch_forward.ts"
caller_line = 23
callee_symbol = "proposeStory"
callee_site = "orch_plane_compose"
bond_id = "@P_conn_mcp_entry_orchestrator"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_orchestrator/orch_plane_compose/orch_plane_compose.ts"
target_start_line = 33
target_end_line = 35

[[edges]]
edge_id = "e004"
caller_symbol = "forwardListScenarios"
caller_file = "impl/connectors/p_conn_mcp_entry_orchestrator/mcp_orch_forward/mcp_orch_forward.ts"
caller_line = 26
callee_symbol = "ListScenariosCall"
callee_site = "mcp_orch_project"
bond_id = "edge_mcp_orch_forward_to_mcp_orch_project"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/connectors/p_conn_mcp_entry_orchestrator/mcp_orch_project/mcp_orch_project.ts"
target_start_line = 17
target_end_line = 17

[[edges]]
edge_id = "e005"
caller_symbol = "forwardListScenarios"
caller_file = "impl/connectors/p_conn_mcp_entry_orchestrator/mcp_orch_forward/mcp_orch_forward.ts"
caller_line = 26
callee_symbol = "ListScenariosReply"
callee_site = "mcp_orch_project"
bond_id = "edge_mcp_orch_forward_to_mcp_orch_project"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/connectors/p_conn_mcp_entry_orchestrator/mcp_orch_project/mcp_orch_project.ts"
target_start_line = 18
target_end_line = 18

[[edges]]
edge_id = "e006"
caller_symbol = "forwardListScenarios"
caller_file = "impl/connectors/p_conn_mcp_entry_orchestrator/mcp_orch_forward/mcp_orch_forward.ts"
caller_line = 27
callee_symbol = "listScenarios"
callee_site = "orch_plane_compose"
bond_id = "@P_conn_mcp_entry_orchestrator"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_orchestrator/orch_plane_compose/orch_plane_compose.ts"
target_start_line = 53
target_end_line = 60

[[edges]]
edge_id = "e007"
caller_symbol = "forwardStartRun"
caller_file = "impl/connectors/p_conn_mcp_entry_orchestrator/mcp_orch_forward/mcp_orch_forward.ts"
caller_line = 30
callee_symbol = "StartRunCall"
callee_site = "ssot_run_state"
bond_id = "ssot_conn_mcp_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 112
target_end_line = 119

[[edges]]
edge_id = "e008"
caller_symbol = "forwardStartRun"
caller_file = "impl/connectors/p_conn_mcp_entry_orchestrator/mcp_orch_forward/mcp_orch_forward.ts"
caller_line = 30
callee_symbol = "StartRunResult"
callee_site = "ssot_run_state"
bond_id = "ssot_conn_mcp_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 121
target_end_line = 127

[[edges]]
edge_id = "e009"
caller_symbol = "forwardStartRun"
caller_file = "impl/connectors/p_conn_mcp_entry_orchestrator/mcp_orch_forward/mcp_orch_forward.ts"
caller_line = 31
callee_symbol = "startRun"
callee_site = "orch_plane_compose"
bond_id = "@P_conn_mcp_entry_orchestrator"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_orchestrator/orch_plane_compose/orch_plane_compose.ts"
target_start_line = 37
target_end_line = 39

[[edges]]
edge_id = "e010"
caller_symbol = "forwardGetRun"
caller_file = "impl/connectors/p_conn_mcp_entry_orchestrator/mcp_orch_forward/mcp_orch_forward.ts"
caller_line = 34
callee_symbol = "GetRunCall"
callee_site = "ssot_run_state"
bond_id = "ssot_conn_mcp_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 129
target_end_line = 132

[[edges]]
edge_id = "e011"
caller_symbol = "forwardGetRun"
caller_file = "impl/connectors/p_conn_mcp_entry_orchestrator/mcp_orch_forward/mcp_orch_forward.ts"
caller_line = 34
callee_symbol = "RunStatusResult"
callee_site = "ssot_run_state"
bond_id = "ssot_conn_mcp_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 142
target_end_line = 144

[[edges]]
edge_id = "e012"
caller_symbol = "forwardGetRun"
caller_file = "impl/connectors/p_conn_mcp_entry_orchestrator/mcp_orch_forward/mcp_orch_forward.ts"
caller_line = 35
callee_symbol = "getRun"
callee_site = "orch_plane_compose"
bond_id = "@P_conn_mcp_entry_orchestrator"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_orchestrator/orch_plane_compose/orch_plane_compose.ts"
target_start_line = 41
target_end_line = 43

[[edges]]
edge_id = "e013"
caller_symbol = "forwardResumeRun"
caller_file = "impl/connectors/p_conn_mcp_entry_orchestrator/mcp_orch_forward/mcp_orch_forward.ts"
caller_line = 38
callee_symbol = "ResumeRunCall"
callee_site = "ssot_run_state"
bond_id = "ssot_conn_mcp_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 134
target_end_line = 140

[[edges]]
edge_id = "e014"
caller_symbol = "forwardResumeRun"
caller_file = "impl/connectors/p_conn_mcp_entry_orchestrator/mcp_orch_forward/mcp_orch_forward.ts"
caller_line = 38
callee_symbol = "RunStatusResult"
callee_site = "ssot_run_state"
bond_id = "ssot_conn_mcp_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 142
target_end_line = 144

[[edges]]
edge_id = "e015"
caller_symbol = "forwardResumeRun"
caller_file = "impl/connectors/p_conn_mcp_entry_orchestrator/mcp_orch_forward/mcp_orch_forward.ts"
caller_line = 39
callee_symbol = "resumeRun"
callee_site = "orch_plane_compose"
bond_id = "@P_conn_mcp_entry_orchestrator"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_orchestrator/orch_plane_compose/orch_plane_compose.ts"
target_start_line = 45
target_end_line = 47

[[edges]]
edge_id = "e016"
caller_symbol = "forwardResolvePageScenarios"
caller_file = "impl/connectors/p_conn_mcp_entry_orchestrator/mcp_orch_forward/mcp_orch_forward.ts"
caller_line = 42
callee_symbol = "ResolveScenariosCall"
callee_site = "mcp_orch_project"
bond_id = "edge_mcp_orch_forward_to_mcp_orch_project"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/connectors/p_conn_mcp_entry_orchestrator/mcp_orch_project/mcp_orch_project.ts"
target_start_line = 19
target_end_line = 19

[[edges]]
edge_id = "e017"
caller_symbol = "forwardResolvePageScenarios"
caller_file = "impl/connectors/p_conn_mcp_entry_orchestrator/mcp_orch_forward/mcp_orch_forward.ts"
caller_line = 42
callee_symbol = "ResolveScenariosReply"
callee_site = "mcp_orch_project"
bond_id = "edge_mcp_orch_forward_to_mcp_orch_project"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/connectors/p_conn_mcp_entry_orchestrator/mcp_orch_project/mcp_orch_project.ts"
target_start_line = 20
target_end_line = 20

[[edges]]
edge_id = "e018"
caller_symbol = "forwardResolvePageScenarios"
caller_file = "impl/connectors/p_conn_mcp_entry_orchestrator/mcp_orch_forward/mcp_orch_forward.ts"
caller_line = 43
callee_symbol = "resolvePageScenarios"
callee_site = "orch_plane_compose"
bond_id = "@P_conn_mcp_entry_orchestrator"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_orchestrator/orch_plane_compose/orch_plane_compose.ts"
target_start_line = 69
target_end_line = 93

[[edges]]
edge_id = "e019"
caller_symbol = "forwardRecordExternalRound"
caller_file = "impl/connectors/p_conn_mcp_entry_orchestrator/mcp_orch_forward/mcp_orch_forward.ts"
caller_line = 46
callee_symbol = "RecordExternalRoundCall"
callee_site = "mcp_orch_project"
bond_id = "edge_mcp_orch_forward_to_mcp_orch_project"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/connectors/p_conn_mcp_entry_orchestrator/mcp_orch_project/mcp_orch_project.ts"
target_start_line = 21
target_end_line = 21

[[edges]]
edge_id = "e020"
caller_symbol = "forwardRecordExternalRound"
caller_file = "impl/connectors/p_conn_mcp_entry_orchestrator/mcp_orch_forward/mcp_orch_forward.ts"
caller_line = 46
callee_symbol = "RecordExternalRoundReply"
callee_site = "mcp_orch_project"
bond_id = "edge_mcp_orch_forward_to_mcp_orch_project"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/connectors/p_conn_mcp_entry_orchestrator/mcp_orch_project/mcp_orch_project.ts"
target_start_line = 22
target_end_line = 22

[[edges]]
edge_id = "e021"
caller_symbol = "forwardRecordExternalRound"
caller_file = "impl/connectors/p_conn_mcp_entry_orchestrator/mcp_orch_forward/mcp_orch_forward.ts"
caller_line = 47
callee_symbol = "recordExternalRound"
callee_site = "orch_plane_compose"
bond_id = "@P_conn_mcp_entry_orchestrator"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_orchestrator/orch_plane_compose/orch_plane_compose.ts"
target_start_line = 49
target_end_line = 51
