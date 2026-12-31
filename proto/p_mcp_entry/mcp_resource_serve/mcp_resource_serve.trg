[header]
schema_version = "2.0"
trg_id = "trg_mcp_resource_serve_001"
rg_ref = "proto/p_mcp_entry/mcp_resource_serve/mcp_resource_serve.rg"
site_id = "mcp_resource_serve"
law_rank = 0
lang = "ts"
source_digest = "sha256:9f3b1f23ec173ca95463e467d2f268a50d782d4ecef76d7aeb5d64c1033937fd"

[[edges]]
edge_id = "e001"
caller_symbol = "registerResources"
caller_file = "impl/p_mcp_entry/mcp_resource_serve/mcp_resource_serve.ts"
caller_line = 27
callee_symbol = "EntryContext"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_mcp_entry"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 212
target_end_line = 220

[[edges]]
edge_id = "e002"
caller_symbol = "registerResources"
caller_file = "impl/p_mcp_entry/mcp_resource_serve/mcp_resource_serve.ts"
caller_line = 34
callee_symbol = "forwardGetPage"
callee_site = "mcp_core_forward"
bond_id = "@P_conn_mcp_entry_spec_core"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/connectors/p_conn_mcp_entry_spec_core/mcp_core_forward/mcp_core_forward.ts"
target_start_line = 14
target_end_line = 16

[[edges]]
edge_id = "e003"
caller_symbol = "registerResources"
caller_file = "impl/p_mcp_entry/mcp_resource_serve/mcp_resource_serve.ts"
caller_line = 40
callee_symbol = "forwardListScenarios"
callee_site = "mcp_orch_forward"
bond_id = "@P_conn_mcp_entry_orchestrator"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/connectors/p_conn_mcp_entry_orchestrator/mcp_orch_forward/mcp_orch_forward.ts"
target_start_line = 26
target_end_line = 28

[[edges]]
edge_id = "e004"
caller_symbol = "registerResources"
caller_file = "impl/p_mcp_entry/mcp_resource_serve/mcp_resource_serve.ts"
caller_line = 40
callee_symbol = "ScenarioCategory"
callee_site = "ssot_scenario_query"
bond_id = "ssot_mcp_entry"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 9
target_end_line = 9

[[edges]]
edge_id = "e005"
caller_symbol = "registerResources"
caller_file = "impl/p_mcp_entry/mcp_resource_serve/mcp_resource_serve.ts"
caller_line = 49
callee_symbol = "forwardGetPageList"
callee_site = "mcp_core_forward"
bond_id = "@P_conn_mcp_entry_spec_core"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/connectors/p_conn_mcp_entry_spec_core/mcp_core_forward/mcp_core_forward.ts"
target_start_line = 18
target_end_line = 20

[[edges]]
edge_id = "e006"
caller_symbol = "registerResources"
caller_file = "impl/p_mcp_entry/mcp_resource_serve/mcp_resource_serve.ts"
caller_line = 59
callee_symbol = "forwardGetAxiomCatalog"
callee_site = "mcp_core_forward"
bond_id = "@P_conn_mcp_entry_spec_core"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/connectors/p_conn_mcp_entry_spec_core/mcp_core_forward/mcp_core_forward.ts"
target_start_line = 10
target_end_line = 12

[[edges]]
edge_id = "e007"
caller_symbol = "registerResources"
caller_file = "impl/p_mcp_entry/mcp_resource_serve/mcp_resource_serve.ts"
caller_line = 65
callee_symbol = "SCENARIO_CATEGORIES"
callee_site = "ssot_scenario_query"
bond_id = "ssot_mcp_entry"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 1
target_end_line = 7

[[edges]]
edge_id = "e008"
caller_symbol = "registerResources"
caller_file = "impl/p_mcp_entry/mcp_resource_serve/mcp_resource_serve.ts"
caller_line = 77
callee_symbol = "forwardReadTheme"
callee_site = "mcp_design_forward"
bond_id = "@P_conn_mcp_entry_design_core"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/connectors/p_conn_mcp_entry_design_core/mcp_design_forward/mcp_design_forward.ts"
target_start_line = 38
target_end_line = 40

[[edges]]
edge_id = "e009"
caller_symbol = "registerResources"
caller_file = "impl/p_mcp_entry/mcp_resource_serve/mcp_resource_serve.ts"
caller_line = 88
callee_symbol = "forwardReadLayout"
callee_site = "mcp_design_forward"
bond_id = "@P_conn_mcp_entry_design_core"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/connectors/p_conn_mcp_entry_design_core/mcp_design_forward/mcp_design_forward.ts"
target_start_line = 42
target_end_line = 44

[[edges]]
edge_id = "e010"
caller_symbol = "registerResources"
caller_file = "impl/p_mcp_entry/mcp_resource_serve/mcp_resource_serve.ts"
caller_line = 99
callee_symbol = "forwardReadCss"
callee_site = "mcp_design_forward"
bond_id = "@P_conn_mcp_entry_design_core"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/connectors/p_conn_mcp_entry_design_core/mcp_design_forward/mcp_design_forward.ts"
target_start_line = 46
target_end_line = 48

[[edges]]
edge_id = "e011"
caller_symbol = "registerResources"
caller_file = "impl/p_mcp_entry/mcp_resource_serve/mcp_resource_serve.ts"
caller_line = 111
callee_symbol = "forwardReadHandoff"
callee_site = "mcp_handoff_forward"
bond_id = "@P_conn_mcp_entry_handoff_gate"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/connectors/p_conn_mcp_entry_handoff_gate/mcp_handoff_forward/mcp_handoff_forward.ts"
target_start_line = 17
target_end_line = 19

[[edges]]
edge_id = "e012"
caller_symbol = "registerResources"
caller_file = "impl/p_mcp_entry/mcp_resource_serve/mcp_resource_serve.ts"
caller_line = 126
callee_symbol = "forwardGetRun"
callee_site = "mcp_orch_forward"
bond_id = "@P_conn_mcp_entry_orchestrator"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/connectors/p_conn_mcp_entry_orchestrator/mcp_orch_forward/mcp_orch_forward.ts"
target_start_line = 34
target_end_line = 36

[[edges]]
edge_id = "e013"
caller_symbol = "registerResources"
caller_file = "impl/p_mcp_entry/mcp_resource_serve/mcp_resource_serve.ts"
caller_line = 136
callee_symbol = "forwardGetPageList"
callee_site = "mcp_core_forward"
bond_id = "@P_conn_mcp_entry_spec_core"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/connectors/p_conn_mcp_entry_spec_core/mcp_core_forward/mcp_core_forward.ts"
target_start_line = 18
target_end_line = 20

[[edges]]
edge_id = "e014"
caller_symbol = "registerResources"
caller_file = "impl/p_mcp_entry/mcp_resource_serve/mcp_resource_serve.ts"
caller_line = 146
callee_symbol = "forwardGetAxiomCatalog"
callee_site = "mcp_core_forward"
bond_id = "@P_conn_mcp_entry_spec_core"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/connectors/p_conn_mcp_entry_spec_core/mcp_core_forward/mcp_core_forward.ts"
target_start_line = 10
target_end_line = 12

[[edges]]
edge_id = "e015"
caller_symbol = "registerResources"
caller_file = "impl/p_mcp_entry/mcp_resource_serve/mcp_resource_serve.ts"
caller_line = 152
callee_symbol = "SCENARIO_CATEGORIES"
callee_site = "ssot_scenario_query"
bond_id = "ssot_mcp_entry"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 1
target_end_line = 7
