[header]
schema_version = "2.0"
trg_id = "trg_ssot_run_state_001"
rg_ref = "proto/p_ssot/ssot_run_state/ssot_run_state.rg"
site_id = "ssot_run_state"
law_rank = 0
lang = "ts"
source_digest = "sha256:57c2ae5dad7682224653fb1aa152fc472d91084b77ccee484fdf1e6841b56815"

[[edges]]
edge_id = "e001"
caller_symbol = "RunCheckpoint"
caller_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
caller_line = 50
callee_symbol = "JsonValue"
callee_site = "ssot_axiom_schema"
bond_id = "edge_ssot_run_state_to_ssot_axiom_schema"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 3
target_end_line = 9

[[edges]]
edge_id = "e002"
caller_symbol = "RunCheckpoint"
caller_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
caller_line = 51
callee_symbol = "RoundAudit"
callee_site = "ssot_mcp_contract"
bond_id = "edge_ssot_run_state_to_ssot_mcp_contract"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 83
target_end_line = 89

[[edges]]
edge_id = "e003"
caller_symbol = "RunCheckpoint"
caller_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
caller_line = 52
callee_symbol = "Violation"
callee_site = "ssot_rule_catalog"
bond_id = "edge_ssot_run_state_to_ssot_rule_catalog"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_rule_catalog/ssot_rule_catalog.ts"
target_start_line = 45
target_end_line = 49

[[edges]]
edge_id = "e004"
caller_symbol = "RunCheckpoint"
caller_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
caller_line = 53
callee_symbol = "FlowGap"
callee_site = "ssot_mcp_contract"
bond_id = "edge_ssot_run_state_to_ssot_mcp_contract"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 68
target_end_line = 74

[[edges]]
edge_id = "e005"
caller_symbol = "RunCheckpoint"
caller_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
caller_line = 54
callee_symbol = "JsonValue"
callee_site = "ssot_axiom_schema"
bond_id = "edge_ssot_run_state_to_ssot_axiom_schema"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 3
target_end_line = 9

[[edges]]
edge_id = "e006"
caller_symbol = "RunStateRecord"
caller_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
caller_line = 71
callee_symbol = "ProposeStoryRequest"
callee_site = "ssot_mcp_contract"
bond_id = "edge_ssot_run_state_to_ssot_mcp_contract"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 17
target_end_line = 25

[[edges]]
edge_id = "e007"
caller_symbol = "RunStateRecord"
caller_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
caller_line = 73
callee_symbol = "ProposeResult"
callee_site = "ssot_mcp_contract"
bond_id = "edge_ssot_run_state_to_ssot_mcp_contract"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 124
target_end_line = 133

[[edges]]
edge_id = "e008"
caller_symbol = "RunStateRecord"
caller_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
caller_line = 74
callee_symbol = "Failure"
callee_site = "ssot_mcp_contract"
bond_id = "edge_ssot_run_state_to_ssot_mcp_contract"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 39
target_end_line = 44

[[edges]]
edge_id = "e009"
caller_symbol = "RoundSnapshot"
caller_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
caller_line = 85
callee_symbol = "JsonValue"
callee_site = "ssot_axiom_schema"
bond_id = "edge_ssot_run_state_to_ssot_axiom_schema"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 3
target_end_line = 9

[[edges]]
edge_id = "e010"
caller_symbol = "RoundSnapshot"
caller_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
caller_line = 86
callee_symbol = "Violation"
callee_site = "ssot_rule_catalog"
bond_id = "edge_ssot_run_state_to_ssot_rule_catalog"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_rule_catalog/ssot_rule_catalog.ts"
target_start_line = 45
target_end_line = 49

[[edges]]
edge_id = "e011"
caller_symbol = "RoundSnapshot"
caller_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
caller_line = 87
callee_symbol = "FlowGap"
callee_site = "ssot_mcp_contract"
bond_id = "edge_ssot_run_state_to_ssot_mcp_contract"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 68
target_end_line = 74

[[edges]]
edge_id = "e012"
caller_symbol = "RoundSnapshot"
caller_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
caller_line = 88
callee_symbol = "RoundAudit"
callee_site = "ssot_mcp_contract"
bond_id = "edge_ssot_run_state_to_ssot_mcp_contract"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 83
target_end_line = 89

[[edges]]
edge_id = "e013"
caller_symbol = "RoundSnapshot"
caller_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
caller_line = 89
callee_symbol = "JsonValue"
callee_site = "ssot_axiom_schema"
bond_id = "edge_ssot_run_state_to_ssot_axiom_schema"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 3
target_end_line = 9

[[edges]]
edge_id = "e014"
caller_symbol = "RoundSnapshot"
caller_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
caller_line = 91
callee_symbol = "SpecDiff"
callee_site = "ssot_mcp_contract"
bond_id = "edge_ssot_run_state_to_ssot_mcp_contract"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 53
target_end_line = 59

[[edges]]
edge_id = "e015"
caller_symbol = "StartRunCall"
caller_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
caller_line = 113
callee_symbol = "ProposeStoryRequest"
callee_site = "ssot_mcp_contract"
bond_id = "edge_ssot_run_state_to_ssot_mcp_contract"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 17
target_end_line = 25

[[edges]]
edge_id = "e016"
caller_symbol = "StartRunCall"
caller_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
caller_line = 114
callee_symbol = "RuntimePaths"
callee_site = "ssot_mcp_contract"
bond_id = "edge_ssot_run_state_to_ssot_mcp_contract"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 27
target_end_line = 32

[[edges]]
edge_id = "e017"
caller_symbol = "StartRunResult"
caller_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
caller_line = 125
callee_symbol = "ProposeResult"
callee_site = "ssot_mcp_contract"
bond_id = "edge_ssot_run_state_to_ssot_mcp_contract"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 124
target_end_line = 133

[[edges]]
edge_id = "e018"
caller_symbol = "StartRunResult"
caller_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
caller_line = 127
callee_symbol = "Failure"
callee_site = "ssot_mcp_contract"
bond_id = "edge_ssot_run_state_to_ssot_mcp_contract"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 39
target_end_line = 44

[[edges]]
edge_id = "e019"
caller_symbol = "ResumeRunCall"
caller_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
caller_line = 137
callee_symbol = "RuntimePaths"
callee_site = "ssot_mcp_contract"
bond_id = "edge_ssot_run_state_to_ssot_mcp_contract"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 27
target_end_line = 32

[[edges]]
edge_id = "e020"
caller_symbol = "RunStatusResult"
caller_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
caller_line = 144
callee_symbol = "Failure"
callee_site = "ssot_mcp_contract"
bond_id = "edge_ssot_run_state_to_ssot_mcp_contract"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 39
target_end_line = 44

[[edges]]
edge_id = "e021"
caller_symbol = "PlaygroundRunRequest"
caller_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
caller_line = 151
callee_symbol = "ReferenceArtifact"
callee_site = "ssot_mcp_contract"
bond_id = "edge_ssot_run_state_to_ssot_mcp_contract"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 11
target_end_line = 15

[[edges]]
edge_id = "e022"
caller_symbol = "RecordRoundRequest"
caller_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
caller_line = 159
callee_symbol = "JsonValue"
callee_site = "ssot_axiom_schema"
bond_id = "edge_ssot_run_state_to_ssot_axiom_schema"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 3
target_end_line = 9

[[edges]]
edge_id = "e023"
caller_symbol = "RecordRoundRequest"
caller_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
caller_line = 160
callee_symbol = "FlowGap"
callee_site = "ssot_mcp_contract"
bond_id = "edge_ssot_run_state_to_ssot_mcp_contract"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 68
target_end_line = 74

[[edges]]
edge_id = "e024"
caller_symbol = "RecordRoundRequest"
caller_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
caller_line = 162
callee_symbol = "E2eScenario"
callee_site = "ssot_mcp_contract"
bond_id = "edge_ssot_run_state_to_ssot_mcp_contract"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 76
target_end_line = 81

[[edges]]
edge_id = "e025"
caller_symbol = "RecordRoundCall"
caller_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
caller_line = 167
callee_symbol = "RuntimePaths"
callee_site = "ssot_mcp_contract"
bond_id = "edge_ssot_run_state_to_ssot_mcp_contract"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 27
target_end_line = 32

[[edges]]
edge_id = "e026"
caller_symbol = "RecordRoundResult"
caller_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
caller_line = 179
callee_symbol = "Violation"
callee_site = "ssot_rule_catalog"
bond_id = "edge_ssot_run_state_to_ssot_rule_catalog"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_rule_catalog/ssot_rule_catalog.ts"
target_start_line = 45
target_end_line = 49

[[edges]]
edge_id = "e027"
caller_symbol = "RecordRoundResult"
caller_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
caller_line = 180
callee_symbol = "SpecDiff"
callee_site = "ssot_mcp_contract"
bond_id = "edge_ssot_run_state_to_ssot_mcp_contract"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 53
target_end_line = 59

[[edges]]
edge_id = "e028"
caller_symbol = "RecordRoundResult"
caller_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
caller_line = 184
callee_symbol = "Failure"
callee_site = "ssot_mcp_contract"
bond_id = "edge_ssot_run_state_to_ssot_mcp_contract"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 39
target_end_line = 44
