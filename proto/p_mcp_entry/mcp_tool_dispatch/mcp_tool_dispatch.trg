[header]
schema_version = "2.0"
trg_id = "trg_mcp_tool_dispatch_001"
rg_ref = "proto/p_mcp_entry/mcp_tool_dispatch/mcp_tool_dispatch.rg"
site_id = "mcp_tool_dispatch"
law_rank = 0
lang = "ts"
source_digest = "sha256:8219ff49614274ccbf9d1e1a60a67b4ad12db0a6dbcba923b45faa6d367cb31c"

[[edges]]
edge_id = "e001"
caller_symbol = "registerTools"
caller_file = "impl/p_mcp_entry/mcp_tool_dispatch/mcp_tool_dispatch.ts"
caller_line = 34
callee_symbol = "SAFE_ID_PATTERN"
callee_site = "ssot_run_state"
bond_id = "ssot_mcp_entry"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 21
target_end_line = 21

[[edges]]
edge_id = "e002"
caller_symbol = "registerTools"
caller_file = "impl/p_mcp_entry/mcp_tool_dispatch/mcp_tool_dispatch.ts"
caller_line = 38
callee_symbol = "REFERENCE_ARTIFACT_KINDS"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_mcp_entry"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 8
target_end_line = 8

[[edges]]
edge_id = "e003"
caller_symbol = "registerTools"
caller_file = "impl/p_mcp_entry/mcp_tool_dispatch/mcp_tool_dispatch.ts"
caller_line = 45
callee_symbol = "JsonValue"
callee_site = "ssot_axiom_schema"
bond_id = "ssot_mcp_entry"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 3
target_end_line = 9

[[edges]]
edge_id = "e004"
caller_symbol = "registerTools"
caller_file = "impl/p_mcp_entry/mcp_tool_dispatch/mcp_tool_dispatch.ts"
caller_line = 46
callee_symbol = "JsonValue"
callee_site = "ssot_axiom_schema"
bond_id = "ssot_mcp_entry"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 3
target_end_line = 9

[[edges]]
edge_id = "e005"
caller_symbol = "registerTools"
caller_file = "impl/p_mcp_entry/mcp_tool_dispatch/mcp_tool_dispatch.ts"
caller_line = 48
callee_symbol = "JsonValue"
callee_site = "ssot_axiom_schema"
bond_id = "ssot_mcp_entry"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 3
target_end_line = 9

[[edges]]
edge_id = "e006"
caller_symbol = "registerTools"
caller_file = "impl/p_mcp_entry/mcp_tool_dispatch/mcp_tool_dispatch.ts"
caller_line = 74
callee_symbol = "EntryContext"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_mcp_entry"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 212
target_end_line = 220

[[edges]]
edge_id = "e007"
caller_symbol = "registerTools"
caller_file = "impl/p_mcp_entry/mcp_tool_dispatch/mcp_tool_dispatch.ts"
caller_line = 99
callee_symbol = "forwardCommitVersion"
callee_site = "mcp_core_forward"
bond_id = "@P_conn_mcp_entry_spec_core"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/connectors/p_conn_mcp_entry_spec_core/mcp_core_forward/mcp_core_forward.ts"
target_start_line = 26
target_end_line = 28

[[edges]]
edge_id = "e008"
caller_symbol = "registerTools"
caller_file = "impl/p_mcp_entry/mcp_tool_dispatch/mcp_tool_dispatch.ts"
caller_line = 120
callee_symbol = "RUN_MODES"
callee_site = "ssot_run_state"
bond_id = "ssot_mcp_entry"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 26
target_end_line = 26

[[edges]]
edge_id = "e009"
caller_symbol = "registerTools"
caller_file = "impl/p_mcp_entry/mcp_tool_dispatch/mcp_tool_dispatch.ts"
caller_line = 125
callee_symbol = "forwardStartRun"
callee_site = "mcp_orch_forward"
bond_id = "@P_conn_mcp_entry_orchestrator"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/connectors/p_conn_mcp_entry_orchestrator/mcp_orch_forward/mcp_orch_forward.ts"
target_start_line = 30
target_end_line = 32

[[edges]]
edge_id = "e010"
caller_symbol = "registerTools"
caller_file = "impl/p_mcp_entry/mcp_tool_dispatch/mcp_tool_dispatch.ts"
caller_line = 149
callee_symbol = "forwardValidateSpec"
callee_site = "mcp_core_forward"
bond_id = "@P_conn_mcp_entry_spec_core"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/connectors/p_conn_mcp_entry_spec_core/mcp_core_forward/mcp_core_forward.ts"
target_start_line = 6
target_end_line = 8

[[edges]]
edge_id = "e011"
caller_symbol = "registerTools"
caller_file = "impl/p_mcp_entry/mcp_tool_dispatch/mcp_tool_dispatch.ts"
caller_line = 149
callee_symbol = "DEFAULT_DOMAIN_PACKS"
callee_site = "ssot_rule_catalog"
bond_id = "ssot_mcp_entry"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_ssot/ssot_rule_catalog/ssot_rule_catalog.ts"
target_start_line = 43
target_end_line = 43

[[edges]]
edge_id = "e012"
caller_symbol = "registerTools"
caller_file = "impl/p_mcp_entry/mcp_tool_dispatch/mcp_tool_dispatch.ts"
caller_line = 166
callee_symbol = "forwardResolvePageScenarios"
callee_site = "mcp_orch_forward"
bond_id = "@P_conn_mcp_entry_orchestrator"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/connectors/p_conn_mcp_entry_orchestrator/mcp_orch_forward/mcp_orch_forward.ts"
target_start_line = 42
target_end_line = 44

[[edges]]
edge_id = "e013"
caller_symbol = "registerTools"
caller_file = "impl/p_mcp_entry/mcp_tool_dispatch/mcp_tool_dispatch.ts"
caller_line = 185
callee_symbol = "PLAYGROUND_MAX_ROUNDS"
callee_site = "ssot_run_state"
bond_id = "ssot_mcp_entry"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 19
target_end_line = 19

[[edges]]
edge_id = "e014"
caller_symbol = "registerTools"
caller_file = "impl/p_mcp_entry/mcp_tool_dispatch/mcp_tool_dispatch.ts"
caller_line = 187
callee_symbol = "GAP_KINDS"
callee_site = "ssot_scenario_query"
bond_id = "ssot_mcp_entry"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 47
target_end_line = 52

[[edges]]
edge_id = "e015"
caller_symbol = "registerTools"
caller_file = "impl/p_mcp_entry/mcp_tool_dispatch/mcp_tool_dispatch.ts"
caller_line = 192
callee_symbol = "forwardRecordExternalRound"
callee_site = "mcp_orch_forward"
bond_id = "@P_conn_mcp_entry_orchestrator"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/connectors/p_conn_mcp_entry_orchestrator/mcp_orch_forward/mcp_orch_forward.ts"
target_start_line = 46
target_end_line = 48

[[edges]]
edge_id = "e016"
caller_symbol = "registerTools"
caller_file = "impl/p_mcp_entry/mcp_tool_dispatch/mcp_tool_dispatch.ts"
caller_line = 199
callee_symbol = "DEFAULT_DOMAIN_PACKS"
callee_site = "ssot_rule_catalog"
bond_id = "ssot_mcp_entry"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_ssot/ssot_rule_catalog/ssot_rule_catalog.ts"
target_start_line = 43
target_end_line = 43

[[edges]]
edge_id = "e017"
caller_symbol = "registerTools"
caller_file = "impl/p_mcp_entry/mcp_tool_dispatch/mcp_tool_dispatch.ts"
caller_line = 229
callee_symbol = "forwardGetRun"
callee_site = "mcp_orch_forward"
bond_id = "@P_conn_mcp_entry_orchestrator"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/connectors/p_conn_mcp_entry_orchestrator/mcp_orch_forward/mcp_orch_forward.ts"
target_start_line = 34
target_end_line = 36

[[edges]]
edge_id = "e018"
caller_symbol = "registerTools"
caller_file = "impl/p_mcp_entry/mcp_tool_dispatch/mcp_tool_dispatch.ts"
caller_line = 236
callee_symbol = "RUN_MODES"
callee_site = "ssot_run_state"
bond_id = "ssot_mcp_entry"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 26
target_end_line = 26

[[edges]]
edge_id = "e019"
caller_symbol = "registerTools"
caller_file = "impl/p_mcp_entry/mcp_tool_dispatch/mcp_tool_dispatch.ts"
caller_line = 239
callee_symbol = "forwardResumeRun"
callee_site = "mcp_orch_forward"
bond_id = "@P_conn_mcp_entry_orchestrator"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/connectors/p_conn_mcp_entry_orchestrator/mcp_orch_forward/mcp_orch_forward.ts"
target_start_line = 38
target_end_line = 40

[[edges]]
edge_id = "e020"
caller_symbol = "registerTools"
caller_file = "impl/p_mcp_entry/mcp_tool_dispatch/mcp_tool_dispatch.ts"
caller_line = 261
callee_symbol = "forwardGenerateTheme"
callee_site = "mcp_design_forward"
bond_id = "@P_conn_mcp_entry_design_core"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/connectors/p_conn_mcp_entry_design_core/mcp_design_forward/mcp_design_forward.ts"
target_start_line = 26
target_end_line = 28

[[edges]]
edge_id = "e021"
caller_symbol = "registerTools"
caller_file = "impl/p_mcp_entry/mcp_tool_dispatch/mcp_tool_dispatch.ts"
caller_line = 276
callee_symbol = "LAYOUT_ARCHETYPES"
callee_site = "ssot_design_schema"
bond_id = "ssot_mcp_entry"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 4
target_end_line = 8

[[edges]]
edge_id = "e022"
caller_symbol = "registerTools"
caller_file = "impl/p_mcp_entry/mcp_tool_dispatch/mcp_tool_dispatch.ts"
caller_line = 280
callee_symbol = "forwardProposeLayout"
callee_site = "mcp_design_forward"
bond_id = "@P_conn_mcp_entry_design_core"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/connectors/p_conn_mcp_entry_design_core/mcp_design_forward/mcp_design_forward.ts"
target_start_line = 30
target_end_line = 32

[[edges]]
edge_id = "e023"
caller_symbol = "registerTools"
caller_file = "impl/p_mcp_entry/mcp_tool_dispatch/mcp_tool_dispatch.ts"
caller_line = 299
callee_symbol = "forwardCompileCss"
callee_site = "mcp_design_forward"
bond_id = "@P_conn_mcp_entry_design_core"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/connectors/p_conn_mcp_entry_design_core/mcp_design_forward/mcp_design_forward.ts"
target_start_line = 34
target_end_line = 36

[[edges]]
edge_id = "e024"
caller_symbol = "registerTools"
caller_file = "impl/p_mcp_entry/mcp_tool_dispatch/mcp_tool_dispatch.ts"
caller_line = 319
callee_symbol = "forwardVerifyJoin"
callee_site = "mcp_handoff_forward"
bond_id = "@P_conn_mcp_entry_handoff_gate"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/connectors/p_conn_mcp_entry_handoff_gate/mcp_handoff_forward/mcp_handoff_forward.ts"
target_start_line = 13
target_end_line = 15

[[edges]]
edge_id = "e025"
caller_symbol = "registerTools"
caller_file = "impl/p_mcp_entry/mcp_tool_dispatch/mcp_tool_dispatch.ts"
caller_line = 343
callee_symbol = "forwardProposeStory"
callee_site = "mcp_orch_forward"
bond_id = "@P_conn_mcp_entry_orchestrator"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/connectors/p_conn_mcp_entry_orchestrator/mcp_orch_forward/mcp_orch_forward.ts"
target_start_line = 22
target_end_line = 24

[[edges]]
edge_id = "e026"
caller_symbol = "registerTools"
caller_file = "impl/p_mcp_entry/mcp_tool_dispatch/mcp_tool_dispatch.ts"
caller_line = 360
callee_symbol = "forwardValidateSpec"
callee_site = "mcp_core_forward"
bond_id = "@P_conn_mcp_entry_spec_core"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/connectors/p_conn_mcp_entry_spec_core/mcp_core_forward/mcp_core_forward.ts"
target_start_line = 6
target_end_line = 8

[[edges]]
edge_id = "e027"
caller_symbol = "registerTools"
caller_file = "impl/p_mcp_entry/mcp_tool_dispatch/mcp_tool_dispatch.ts"
caller_line = 360
callee_symbol = "DEFAULT_DOMAIN_PACKS"
callee_site = "ssot_rule_catalog"
bond_id = "ssot_mcp_entry"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_ssot/ssot_rule_catalog/ssot_rule_catalog.ts"
target_start_line = 43
target_end_line = 43

[[edges]]
edge_id = "e028"
caller_symbol = "registerTools"
caller_file = "impl/p_mcp_entry/mcp_tool_dispatch/mcp_tool_dispatch.ts"
caller_line = 370
callee_symbol = "forwardRenderWireframe"
callee_site = "mcp_core_forward"
bond_id = "@P_conn_mcp_entry_spec_core"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/connectors/p_conn_mcp_entry_spec_core/mcp_core_forward/mcp_core_forward.ts"
target_start_line = 22
target_end_line = 24

[[edges]]
edge_id = "e029"
caller_symbol = "registerTools"
caller_file = "impl/p_mcp_entry/mcp_tool_dispatch/mcp_tool_dispatch.ts"
caller_line = 372
callee_symbol = "publishPreview"
callee_site = "mcp_preview_serve"
bond_id = "edge_mcp_tool_dispatch_to_mcp_preview_serve"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_mcp_entry/mcp_preview_serve/mcp_preview_serve.ts"
target_start_line = 88
target_end_line = 95
