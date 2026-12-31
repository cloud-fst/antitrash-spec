[header]
schema_version = "2.0"
trg_id = "trg_orch_run_dispatch_001"
rg_ref = "proto/p_orchestrator/orch_run_dispatch/orch_run_dispatch.rg"
site_id = "orch_run_dispatch"
law_rank = 0
lang = "ts"
source_digest = "sha256:17d9fad1dac48e52ed0a244fae6807e2e340bd8ba106a09b7a022b0d1369acc3"

[[edges]]
edge_id = "e001"
caller_symbol = "createRunDispatcher"
caller_file = "impl/p_orchestrator/orch_run_dispatch/orch_run_dispatch.ts"
caller_line = 24
callee_symbol = "Violation"
callee_site = "ssot_rule_catalog"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_rule_catalog/ssot_rule_catalog.ts"
target_start_line = 45
target_end_line = 49

[[edges]]
edge_id = "e002"
caller_symbol = "createRunDispatcher"
caller_file = "impl/p_orchestrator/orch_run_dispatch/orch_run_dispatch.ts"
caller_line = 24
callee_symbol = "Failure"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 39
target_end_line = 44

[[edges]]
edge_id = "e003"
caller_symbol = "createRunDispatcher"
caller_file = "impl/p_orchestrator/orch_run_dispatch/orch_run_dispatch.ts"
caller_line = 31
callee_symbol = "Failure"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 39
target_end_line = 44

[[edges]]
edge_id = "e004"
caller_symbol = "createRunDispatcher"
caller_file = "impl/p_orchestrator/orch_run_dispatch/orch_run_dispatch.ts"
caller_line = 37
callee_symbol = "RunMode"
callee_site = "ssot_run_state"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 27
target_end_line = 27

[[edges]]
edge_id = "e005"
caller_symbol = "createRunDispatcher"
caller_file = "impl/p_orchestrator/orch_run_dispatch/orch_run_dispatch.ts"
caller_line = 37
callee_symbol = "DriverSource"
callee_site = "ssot_run_state"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 24
target_end_line = 24

[[edges]]
edge_id = "e006"
caller_symbol = "createRunDispatcher"
caller_file = "impl/p_orchestrator/orch_run_dispatch/orch_run_dispatch.ts"
caller_line = 49
callee_symbol = "JsonValue"
callee_site = "ssot_axiom_schema"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 3
target_end_line = 9

[[edges]]
edge_id = "e007"
caller_symbol = "createRunDispatcher"
caller_file = "impl/p_orchestrator/orch_run_dispatch/orch_run_dispatch.ts"
caller_line = 51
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
caller_symbol = "createRunDispatcher"
caller_file = "impl/p_orchestrator/orch_run_dispatch/orch_run_dispatch.ts"
caller_line = 53
callee_symbol = "JsonValue"
callee_site = "ssot_axiom_schema"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 3
target_end_line = 9

[[edges]]
edge_id = "e009"
caller_symbol = "createRunDispatcher"
caller_file = "impl/p_orchestrator/orch_run_dispatch/orch_run_dispatch.ts"
caller_line = 57
callee_symbol = "DispatcherDeps"
callee_site = "orch_pipeline_port"
bond_id = "edge_orch_run_dispatch_to_orch_pipeline_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_orchestrator/orch_pipeline_port/orch_pipeline_port.ts"
target_start_line = 41
target_end_line = 41

[[edges]]
edge_id = "e010"
caller_symbol = "createRunDispatcher"
caller_file = "impl/p_orchestrator/orch_run_dispatch/orch_run_dispatch.ts"
caller_line = 57
callee_symbol = "JsonValue"
callee_site = "ssot_axiom_schema"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 3
target_end_line = 9

[[edges]]
edge_id = "e011"
caller_symbol = "createRunDispatcher"
caller_file = "impl/p_orchestrator/orch_run_dispatch/orch_run_dispatch.ts"
caller_line = 57
callee_symbol = "Failure"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 39
target_end_line = 44

[[edges]]
edge_id = "e012"
caller_symbol = "createRunDispatcher"
caller_file = "impl/p_orchestrator/orch_run_dispatch/orch_run_dispatch.ts"
caller_line = 59
callee_symbol = "JsonValue"
callee_site = "ssot_axiom_schema"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 3
target_end_line = 9

[[edges]]
edge_id = "e013"
caller_symbol = "createRunDispatcher"
caller_file = "impl/p_orchestrator/orch_run_dispatch/orch_run_dispatch.ts"
caller_line = 65
callee_symbol = "DispatcherDeps"
callee_site = "orch_pipeline_port"
bond_id = "edge_orch_run_dispatch_to_orch_pipeline_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_orchestrator/orch_pipeline_port/orch_pipeline_port.ts"
target_start_line = 41
target_end_line = 41

[[edges]]
edge_id = "e014"
caller_symbol = "createRunDispatcher"
caller_file = "impl/p_orchestrator/orch_run_dispatch/orch_run_dispatch.ts"
caller_line = 66
callee_symbol = "RunStore"
callee_site = "orch_run_port"
bond_id = "edge_orch_run_dispatch_to_orch_run_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_orchestrator/orch_run_port/orch_run_port.ts"
target_start_line = 43
target_end_line = 47

[[edges]]
edge_id = "e015"
caller_symbol = "createRunDispatcher"
caller_file = "impl/p_orchestrator/orch_run_dispatch/orch_run_dispatch.ts"
caller_line = 67
callee_symbol = "WriteRoundSnapshot"
callee_site = "orch_run_port"
bond_id = "edge_orch_run_dispatch_to_orch_run_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_orchestrator/orch_run_port/orch_run_port.ts"
target_start_line = 41
target_end_line = 41

[[edges]]
edge_id = "e016"
caller_symbol = "createRunDispatcher"
caller_file = "impl/p_orchestrator/orch_run_dispatch/orch_run_dispatch.ts"
caller_line = 68
callee_symbol = "RunDispatcher"
callee_site = "orch_run_port"
bond_id = "edge_orch_run_dispatch_to_orch_run_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_orchestrator/orch_run_port/orch_run_port.ts"
target_start_line = 49
target_end_line = 55

[[edges]]
edge_id = "e017"
caller_symbol = "createRunDispatcher"
caller_file = "impl/p_orchestrator/orch_run_dispatch/orch_run_dispatch.ts"
caller_line = 72
callee_symbol = "Failure"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 39
target_end_line = 44

[[edges]]
edge_id = "e018"
caller_symbol = "createRunDispatcher"
caller_file = "impl/p_orchestrator/orch_run_dispatch/orch_run_dispatch.ts"
caller_line = 76
callee_symbol = "MAX_CONCURRENT_RUNS"
callee_site = "ssot_run_state"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 18
target_end_line = 18

[[edges]]
edge_id = "e019"
caller_symbol = "createRunDispatcher"
caller_file = "impl/p_orchestrator/orch_run_dispatch/orch_run_dispatch.ts"
caller_line = 77
callee_symbol = "MAX_CONCURRENT_RUNS"
callee_site = "ssot_run_state"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 18
target_end_line = 18

[[edges]]
edge_id = "e020"
caller_symbol = "createRunDispatcher"
caller_file = "impl/p_orchestrator/orch_run_dispatch/orch_run_dispatch.ts"
caller_line = 93
callee_symbol = "StartRunCall"
callee_site = "ssot_run_state"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 112
target_end_line = 119

[[edges]]
edge_id = "e021"
caller_symbol = "createRunDispatcher"
caller_file = "impl/p_orchestrator/orch_run_dispatch/orch_run_dispatch.ts"
caller_line = 94
callee_symbol = "RunStateRecord"
callee_site = "ssot_run_state"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 57
target_end_line = 78

[[edges]]
edge_id = "e022"
caller_symbol = "createRunDispatcher"
caller_file = "impl/p_orchestrator/orch_run_dispatch/orch_run_dispatch.ts"
caller_line = 96
callee_symbol = "PipelineResumeState"
callee_site = "orch_run_port"
bond_id = "edge_orch_run_dispatch_to_orch_run_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_orchestrator/orch_run_port/orch_run_port.ts"
target_start_line = 26
target_end_line = 33

[[edges]]
edge_id = "e023"
caller_symbol = "createRunDispatcher"
caller_file = "impl/p_orchestrator/orch_run_dispatch/orch_run_dispatch.ts"
caller_line = 97
callee_symbol = "RunStateRecord"
callee_site = "ssot_run_state"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 57
target_end_line = 78

[[edges]]
edge_id = "e024"
caller_symbol = "createRunDispatcher"
caller_file = "impl/p_orchestrator/orch_run_dispatch/orch_run_dispatch.ts"
caller_line = 97
callee_symbol = "ProposeResult"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 124
target_end_line = 133

[[edges]]
edge_id = "e025"
caller_symbol = "createRunDispatcher"
caller_file = "impl/p_orchestrator/orch_run_dispatch/orch_run_dispatch.ts"
caller_line = 103
callee_symbol = "runPipeline"
callee_site = "orch_pipeline_run"
bond_id = "edge_orch_run_dispatch_to_orch_pipeline_run"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_orchestrator/orch_pipeline_run/orch_pipeline_run.ts"
target_start_line = 263
target_end_line = 389

[[edges]]
edge_id = "e026"
caller_symbol = "createRunDispatcher"
caller_file = "impl/p_orchestrator/orch_run_dispatch/orch_run_dispatch.ts"
caller_line = 109
callee_symbol = "RoundCompleteEvent"
callee_site = "orch_run_port"
bond_id = "edge_orch_run_dispatch_to_orch_run_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_orchestrator/orch_run_port/orch_run_port.ts"
target_start_line = 16
target_end_line = 24

[[edges]]
edge_id = "e027"
caller_symbol = "createRunDispatcher"
caller_file = "impl/p_orchestrator/orch_run_dispatch/orch_run_dispatch.ts"
caller_line = 171
callee_symbol = "RunStateRecord"
callee_site = "ssot_run_state"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 57
target_end_line = 78

[[edges]]
edge_id = "e028"
caller_symbol = "createRunDispatcher"
caller_file = "impl/p_orchestrator/orch_run_dispatch/orch_run_dispatch.ts"
caller_line = 200
callee_symbol = "RecordRoundCall"
callee_site = "ssot_run_state"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 165
target_end_line = 170

[[edges]]
edge_id = "e029"
caller_symbol = "createRunDispatcher"
caller_file = "impl/p_orchestrator/orch_run_dispatch/orch_run_dispatch.ts"
caller_line = 200
callee_symbol = "RecordRoundResult"
callee_site = "ssot_run_state"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 172
target_end_line = 184

[[edges]]
edge_id = "e030"
caller_symbol = "createRunDispatcher"
caller_file = "impl/p_orchestrator/orch_run_dispatch/orch_run_dispatch.ts"
caller_line = 205
callee_symbol = "PLAYGROUND_MAX_ROUNDS"
callee_site = "ssot_run_state"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 19
target_end_line = 19

[[edges]]
edge_id = "e031"
caller_symbol = "createRunDispatcher"
caller_file = "impl/p_orchestrator/orch_run_dispatch/orch_run_dispatch.ts"
caller_line = 206
callee_symbol = "PLAYGROUND_MAX_ROUNDS"
callee_site = "ssot_run_state"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 19
target_end_line = 19

[[edges]]
edge_id = "e032"
caller_symbol = "createRunDispatcher"
caller_file = "impl/p_orchestrator/orch_run_dispatch/orch_run_dispatch.ts"
caller_line = 208
callee_symbol = "RunStateRecord"
callee_site = "ssot_run_state"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 57
target_end_line = 78

[[edges]]
edge_id = "e033"
caller_symbol = "createRunDispatcher"
caller_file = "impl/p_orchestrator/orch_run_dispatch/orch_run_dispatch.ts"
caller_line = 233
callee_symbol = "Violation"
callee_site = "ssot_rule_catalog"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_rule_catalog/ssot_rule_catalog.ts"
target_start_line = 45
target_end_line = 49

[[edges]]
edge_id = "e034"
caller_symbol = "createRunDispatcher"
caller_file = "impl/p_orchestrator/orch_run_dispatch/orch_run_dispatch.ts"
caller_line = 238
callee_symbol = "extractHotspotZones"
callee_site = "orch_pipeline_run"
bond_id = "edge_orch_run_dispatch_to_orch_pipeline_run"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_orchestrator/orch_pipeline_run/orch_pipeline_run.ts"
target_start_line = 190
target_end_line = 223

[[edges]]
edge_id = "e035"
caller_symbol = "createRunDispatcher"
caller_file = "impl/p_orchestrator/orch_run_dispatch/orch_run_dispatch.ts"
caller_line = 239
callee_symbol = "FlowGap"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 68
target_end_line = 74

[[edges]]
edge_id = "e036"
caller_symbol = "createRunDispatcher"
caller_file = "impl/p_orchestrator/orch_run_dispatch/orch_run_dispatch.ts"
caller_line = 258
callee_symbol = "RoundAudit"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 83
target_end_line = 89

[[edges]]
edge_id = "e037"
caller_symbol = "createRunDispatcher"
caller_file = "impl/p_orchestrator/orch_run_dispatch/orch_run_dispatch.ts"
caller_line = 272
callee_symbol = "ProposeStoryRequest"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 17
target_end_line = 25

[[edges]]
edge_id = "e038"
caller_symbol = "createRunDispatcher"
caller_file = "impl/p_orchestrator/orch_run_dispatch/orch_run_dispatch.ts"
caller_line = 275
callee_symbol = "PLAYGROUND_MAX_ROUNDS"
callee_site = "ssot_run_state"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 19
target_end_line = 19

[[edges]]
edge_id = "e039"
caller_symbol = "createRunDispatcher"
caller_file = "impl/p_orchestrator/orch_run_dispatch/orch_run_dispatch.ts"
caller_line = 279
callee_symbol = "RunStateRecord"
callee_site = "ssot_run_state"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 57
target_end_line = 78

[[edges]]
edge_id = "e040"
caller_symbol = "createRunDispatcher"
caller_file = "impl/p_orchestrator/orch_run_dispatch/orch_run_dispatch.ts"
caller_line = 289
callee_symbol = "PLAYGROUND_MAX_ROUNDS"
callee_site = "ssot_run_state"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 19
target_end_line = 19

[[edges]]
edge_id = "e041"
caller_symbol = "createRunDispatcher"
caller_file = "impl/p_orchestrator/orch_run_dispatch/orch_run_dispatch.ts"
caller_line = 292
callee_symbol = "DEFAULT_MAX_TOKENS_BUDGET"
callee_site = "ssot_run_state"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 16
target_end_line = 16

[[edges]]
edge_id = "e042"
caller_symbol = "createRunDispatcher"
caller_file = "impl/p_orchestrator/orch_run_dispatch/orch_run_dispatch.ts"
caller_line = 327
callee_symbol = "StartRunCall"
callee_site = "ssot_run_state"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 112
target_end_line = 119

[[edges]]
edge_id = "e043"
caller_symbol = "createRunDispatcher"
caller_file = "impl/p_orchestrator/orch_run_dispatch/orch_run_dispatch.ts"
caller_line = 327
callee_symbol = "StartRunResult"
callee_site = "ssot_run_state"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 121
target_end_line = 127

[[edges]]
edge_id = "e044"
caller_symbol = "createRunDispatcher"
caller_file = "impl/p_orchestrator/orch_run_dispatch/orch_run_dispatch.ts"
caller_line = 331
callee_symbol = "DEFAULT_MAX_TOKENS_BUDGET"
callee_site = "ssot_run_state"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 16
target_end_line = 16

[[edges]]
edge_id = "e045"
caller_symbol = "createRunDispatcher"
caller_file = "impl/p_orchestrator/orch_run_dispatch/orch_run_dispatch.ts"
caller_line = 340
callee_symbol = "RunStateRecord"
callee_site = "ssot_run_state"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 57
target_end_line = 78

[[edges]]
edge_id = "e046"
caller_symbol = "createRunDispatcher"
caller_file = "impl/p_orchestrator/orch_run_dispatch/orch_run_dispatch.ts"
caller_line = 377
callee_symbol = "GetRunCall"
callee_site = "ssot_run_state"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 129
target_end_line = 132

[[edges]]
edge_id = "e047"
caller_symbol = "createRunDispatcher"
caller_file = "impl/p_orchestrator/orch_run_dispatch/orch_run_dispatch.ts"
caller_line = 377
callee_symbol = "RunStatusResult"
callee_site = "ssot_run_state"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 142
target_end_line = 144

[[edges]]
edge_id = "e048"
caller_symbol = "createRunDispatcher"
caller_file = "impl/p_orchestrator/orch_run_dispatch/orch_run_dispatch.ts"
caller_line = 389
callee_symbol = "ResumeRunCall"
callee_site = "ssot_run_state"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 134
target_end_line = 140

[[edges]]
edge_id = "e049"
caller_symbol = "createRunDispatcher"
caller_file = "impl/p_orchestrator/orch_run_dispatch/orch_run_dispatch.ts"
caller_line = 389
callee_symbol = "RunStatusResult"
callee_site = "ssot_run_state"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 142
target_end_line = 144

[[edges]]
edge_id = "e050"
caller_symbol = "createRunDispatcher"
caller_file = "impl/p_orchestrator/orch_run_dispatch/orch_run_dispatch.ts"
caller_line = 397
callee_symbol = "RunStateRecord"
callee_site = "ssot_run_state"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 57
target_end_line = 78

[[edges]]
edge_id = "e051"
caller_symbol = "createRunDispatcher"
caller_file = "impl/p_orchestrator/orch_run_dispatch/orch_run_dispatch.ts"
caller_line = 422
callee_symbol = "MAX_RESUMES"
callee_site = "ssot_run_state"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 15
target_end_line = 15

[[edges]]
edge_id = "e052"
caller_symbol = "createRunDispatcher"
caller_file = "impl/p_orchestrator/orch_run_dispatch/orch_run_dispatch.ts"
caller_line = 427
callee_symbol = "MAX_RESUMES"
callee_site = "ssot_run_state"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 15
target_end_line = 15

[[edges]]
edge_id = "e053"
caller_symbol = "createRunDispatcher"
caller_file = "impl/p_orchestrator/orch_run_dispatch/orch_run_dispatch.ts"
caller_line = 445
callee_symbol = "RunStateRecord"
callee_site = "ssot_run_state"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 57
target_end_line = 78

[[edges]]
edge_id = "e054"
caller_symbol = "createRunDispatcher"
caller_file = "impl/p_orchestrator/orch_run_dispatch/orch_run_dispatch.ts"
caller_line = 465
callee_symbol = "PipelineResumeState"
callee_site = "orch_run_port"
bond_id = "edge_orch_run_dispatch_to_orch_run_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_orchestrator/orch_run_port/orch_run_port.ts"
target_start_line = 26
target_end_line = 33

[[edges]]
edge_id = "e055"
caller_symbol = "createRunDispatcher"
caller_file = "impl/p_orchestrator/orch_run_dispatch/orch_run_dispatch.ts"
caller_line = 483
callee_symbol = "ProposeCall"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 34
target_end_line = 37

[[edges]]
edge_id = "e056"
caller_symbol = "createRunDispatcher"
caller_file = "impl/p_orchestrator/orch_run_dispatch/orch_run_dispatch.ts"
caller_line = 483
callee_symbol = "ProposeResult"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 124
target_end_line = 133

[[edges]]
edge_id = "e057"
caller_symbol = "createRunDispatcher"
caller_file = "impl/p_orchestrator/orch_run_dispatch/orch_run_dispatch.ts"
caller_line = 489
callee_symbol = "runPipeline"
callee_site = "orch_pipeline_run"
bond_id = "edge_orch_run_dispatch_to_orch_pipeline_run"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_orchestrator/orch_pipeline_run/orch_pipeline_run.ts"
target_start_line = 263
target_end_line = 389
