[header]
schema_version = "2.0"
trg_id = "trg_mcp_orch_project_001"
rg_ref = "proto/connectors/p_conn_mcp_entry_orchestrator/mcp_orch_project/mcp_orch_project.rg"
site_id = "mcp_orch_project"
law_rank = 0
lang = "ts"
source_digest = "sha256:79ea5ac87e1fe5454cfa680757182d643abaf76bd402a1cc74d86c8bd0b75abd"

[[edges]]
edge_id = "e001"
caller_symbol = "ProposeStoryCall"
caller_file = "impl/connectors/p_conn_mcp_entry_orchestrator/mcp_orch_project/mcp_orch_project.ts"
caller_line = 15
callee_symbol = "ProposeCall"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_conn_mcp_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 34
target_end_line = 37

[[edges]]
edge_id = "e002"
caller_symbol = "ProposeStoryReply"
caller_file = "impl/connectors/p_conn_mcp_entry_orchestrator/mcp_orch_project/mcp_orch_project.ts"
caller_line = 16
callee_symbol = "ProposeResult"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_conn_mcp_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 124
target_end_line = 133

[[edges]]
edge_id = "e003"
caller_symbol = "ListScenariosCall"
caller_file = "impl/connectors/p_conn_mcp_entry_orchestrator/mcp_orch_project/mcp_orch_project.ts"
caller_line = 17
callee_symbol = "ScenarioQuery"
callee_site = "ssot_scenario_query"
bond_id = "ssot_conn_mcp_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 69
target_end_line = 77

[[edges]]
edge_id = "e004"
caller_symbol = "ListScenariosReply"
caller_file = "impl/connectors/p_conn_mcp_entry_orchestrator/mcp_orch_project/mcp_orch_project.ts"
caller_line = 18
callee_symbol = "ScenarioListResult"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_conn_mcp_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 190
target_end_line = 190

[[edges]]
edge_id = "e005"
caller_symbol = "ResolveScenariosCall"
caller_file = "impl/connectors/p_conn_mcp_entry_orchestrator/mcp_orch_project/mcp_orch_project.ts"
caller_line = 19
callee_symbol = "ResolvePageScenariosCall"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_conn_mcp_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 192
target_end_line = 200

[[edges]]
edge_id = "e006"
caller_symbol = "ResolveScenariosReply"
caller_file = "impl/connectors/p_conn_mcp_entry_orchestrator/mcp_orch_project/mcp_orch_project.ts"
caller_line = 20
callee_symbol = "ResolvePageScenariosResult"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_conn_mcp_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 202
target_end_line = 210

[[edges]]
edge_id = "e007"
caller_symbol = "RecordExternalRoundCall"
caller_file = "impl/connectors/p_conn_mcp_entry_orchestrator/mcp_orch_project/mcp_orch_project.ts"
caller_line = 21
callee_symbol = "RecordRoundCall"
callee_site = "ssot_run_state"
bond_id = "ssot_conn_mcp_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 165
target_end_line = 170

[[edges]]
edge_id = "e008"
caller_symbol = "RecordExternalRoundReply"
caller_file = "impl/connectors/p_conn_mcp_entry_orchestrator/mcp_orch_project/mcp_orch_project.ts"
caller_line = 22
callee_symbol = "RecordRoundResult"
callee_site = "ssot_run_state"
bond_id = "ssot_conn_mcp_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 172
target_end_line = 184

[[edges]]
edge_id = "e009"
caller_symbol = "WireCall"
caller_file = "impl/connectors/p_conn_mcp_entry_orchestrator/mcp_orch_project/mcp_orch_project.ts"
caller_line = 24
callee_symbol = "StartRunCall"
callee_site = "ssot_run_state"
bond_id = "ssot_conn_mcp_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 112
target_end_line = 119

[[edges]]
edge_id = "e010"
caller_symbol = "WireCall"
caller_file = "impl/connectors/p_conn_mcp_entry_orchestrator/mcp_orch_project/mcp_orch_project.ts"
caller_line = 24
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
caller_symbol = "WireCall"
caller_file = "impl/connectors/p_conn_mcp_entry_orchestrator/mcp_orch_project/mcp_orch_project.ts"
caller_line = 24
callee_symbol = "ResumeRunCall"
callee_site = "ssot_run_state"
bond_id = "ssot_conn_mcp_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 134
target_end_line = 140

[[edges]]
edge_id = "e012"
caller_symbol = "WireReply"
caller_file = "impl/connectors/p_conn_mcp_entry_orchestrator/mcp_orch_project/mcp_orch_project.ts"
caller_line = 28
callee_symbol = "StartRunResult"
callee_site = "ssot_run_state"
bond_id = "ssot_conn_mcp_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 121
target_end_line = 127

[[edges]]
edge_id = "e013"
caller_symbol = "WireReply"
caller_file = "impl/connectors/p_conn_mcp_entry_orchestrator/mcp_orch_project/mcp_orch_project.ts"
caller_line = 29
callee_symbol = "RunStatusResult"
callee_site = "ssot_run_state"
bond_id = "ssot_conn_mcp_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 142
target_end_line = 144

[[edges]]
edge_id = "e014"
caller_symbol = "WireReply"
caller_file = "impl/connectors/p_conn_mcp_entry_orchestrator/mcp_orch_project/mcp_orch_project.ts"
caller_line = 30
callee_symbol = "RunStatusResult"
callee_site = "ssot_run_state"
bond_id = "ssot_conn_mcp_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 142
target_end_line = 144
