[header]
schema_version = "2.0"
trg_id = "trg_orch_run_port_001"
rg_ref = "proto/p_orchestrator/orch_run_port/orch_run_port.rg"
site_id = "orch_run_port"
law_rank = 0
lang = "ts"
source_digest = "sha256:30a907fb11d8ecc9c36cb493101020f860976c1ea9ea307cf6a25debaf231090"

[[edges]]
edge_id = "e001"
caller_symbol = "RoundCompleteEvent"
caller_file = "impl/p_orchestrator/orch_run_port/orch_run_port.ts"
caller_line = 18
callee_symbol = "JsonValue"
callee_site = "ssot_axiom_schema"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 3
target_end_line = 9

[[edges]]
edge_id = "e002"
caller_symbol = "RoundCompleteEvent"
caller_file = "impl/p_orchestrator/orch_run_port/orch_run_port.ts"
caller_line = 19
callee_symbol = "RoundAudit"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 83
target_end_line = 89

[[edges]]
edge_id = "e003"
caller_symbol = "RoundCompleteEvent"
caller_file = "impl/p_orchestrator/orch_run_port/orch_run_port.ts"
caller_line = 20
callee_symbol = "Violation"
callee_site = "ssot_rule_catalog"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_rule_catalog/ssot_rule_catalog.ts"
target_start_line = 45
target_end_line = 49

[[edges]]
edge_id = "e004"
caller_symbol = "RoundCompleteEvent"
caller_file = "impl/p_orchestrator/orch_run_port/orch_run_port.ts"
caller_line = 21
callee_symbol = "FlowGap"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 68
target_end_line = 74

[[edges]]
edge_id = "e005"
caller_symbol = "RoundCompleteEvent"
caller_file = "impl/p_orchestrator/orch_run_port/orch_run_port.ts"
caller_line = 22
callee_symbol = "JsonValue"
callee_site = "ssot_axiom_schema"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 3
target_end_line = 9

[[edges]]
edge_id = "e006"
caller_symbol = "PipelineResumeState"
caller_file = "impl/p_orchestrator/orch_run_port/orch_run_port.ts"
caller_line = 29
callee_symbol = "RoundAudit"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 83
target_end_line = 89

[[edges]]
edge_id = "e007"
caller_symbol = "PipelineResumeState"
caller_file = "impl/p_orchestrator/orch_run_port/orch_run_port.ts"
caller_line = 30
callee_symbol = "JsonValue"
callee_site = "ssot_axiom_schema"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 3
target_end_line = 9

[[edges]]
edge_id = "e008"
caller_symbol = "PipelineResumeState"
caller_file = "impl/p_orchestrator/orch_run_port/orch_run_port.ts"
caller_line = 31
callee_symbol = "Violation"
callee_site = "ssot_rule_catalog"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_rule_catalog/ssot_rule_catalog.ts"
target_start_line = 45
target_end_line = 49

[[edges]]
edge_id = "e009"
caller_symbol = "PipelineResumeState"
caller_file = "impl/p_orchestrator/orch_run_port/orch_run_port.ts"
caller_line = 32
callee_symbol = "FlowGap"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 68
target_end_line = 74

[[edges]]
edge_id = "e010"
caller_symbol = "WriteRoundSnapshot"
caller_file = "impl/p_orchestrator/orch_run_port/orch_run_port.ts"
caller_line = 41
callee_symbol = "RoundSnapshot"
callee_site = "ssot_run_state"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 80
target_end_line = 92

[[edges]]
edge_id = "e011"
caller_symbol = "RunStore"
caller_file = "impl/p_orchestrator/orch_run_port/orch_run_port.ts"
caller_line = 45
callee_symbol = "RunStateRecord"
callee_site = "ssot_run_state"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 57
target_end_line = 78

[[edges]]
edge_id = "e012"
caller_symbol = "RunStore"
caller_file = "impl/p_orchestrator/orch_run_port/orch_run_port.ts"
caller_line = 46
callee_symbol = "RunStateRecord"
callee_site = "ssot_run_state"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 57
target_end_line = 78

[[edges]]
edge_id = "e013"
caller_symbol = "RunDispatcher"
caller_file = "impl/p_orchestrator/orch_run_port/orch_run_port.ts"
caller_line = 50
callee_symbol = "StartRunCall"
callee_site = "ssot_run_state"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 112
target_end_line = 119

[[edges]]
edge_id = "e014"
caller_symbol = "RunDispatcher"
caller_file = "impl/p_orchestrator/orch_run_port/orch_run_port.ts"
caller_line = 50
callee_symbol = "StartRunResult"
callee_site = "ssot_run_state"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 121
target_end_line = 127

[[edges]]
edge_id = "e015"
caller_symbol = "RunDispatcher"
caller_file = "impl/p_orchestrator/orch_run_port/orch_run_port.ts"
caller_line = 51
callee_symbol = "GetRunCall"
callee_site = "ssot_run_state"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 129
target_end_line = 132

[[edges]]
edge_id = "e016"
caller_symbol = "RunDispatcher"
caller_file = "impl/p_orchestrator/orch_run_port/orch_run_port.ts"
caller_line = 51
callee_symbol = "RunStatusResult"
callee_site = "ssot_run_state"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 142
target_end_line = 144

[[edges]]
edge_id = "e017"
caller_symbol = "RunDispatcher"
caller_file = "impl/p_orchestrator/orch_run_port/orch_run_port.ts"
caller_line = 52
callee_symbol = "ResumeRunCall"
callee_site = "ssot_run_state"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 134
target_end_line = 140

[[edges]]
edge_id = "e018"
caller_symbol = "RunDispatcher"
caller_file = "impl/p_orchestrator/orch_run_port/orch_run_port.ts"
caller_line = 52
callee_symbol = "RunStatusResult"
callee_site = "ssot_run_state"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 142
target_end_line = 144

[[edges]]
edge_id = "e019"
caller_symbol = "RunDispatcher"
caller_file = "impl/p_orchestrator/orch_run_port/orch_run_port.ts"
caller_line = 53
callee_symbol = "ProposeCall"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 34
target_end_line = 37

[[edges]]
edge_id = "e020"
caller_symbol = "RunDispatcher"
caller_file = "impl/p_orchestrator/orch_run_port/orch_run_port.ts"
caller_line = 53
callee_symbol = "ProposeResult"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 124
target_end_line = 133

[[edges]]
edge_id = "e021"
caller_symbol = "RunDispatcher"
caller_file = "impl/p_orchestrator/orch_run_port/orch_run_port.ts"
caller_line = 54
callee_symbol = "RecordRoundCall"
callee_site = "ssot_run_state"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 165
target_end_line = 170

[[edges]]
edge_id = "e022"
caller_symbol = "RunDispatcher"
caller_file = "impl/p_orchestrator/orch_run_port/orch_run_port.ts"
caller_line = 54
callee_symbol = "RecordRoundResult"
callee_site = "ssot_run_state"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 172
target_end_line = 184
