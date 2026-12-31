[header]
schema_version = "2.0"
trg_id = "trg_orch_core_project_001"
rg_ref = "proto/connectors/p_conn_orchestrator_spec_core/orch_core_project/orch_core_project.rg"
site_id = "orch_core_project"
law_rank = 0
lang = "ts"
source_digest = "sha256:103c3d025f2832a911f6774bbc600c79cc57d48ab4b75efb1787040c597e9fe3"

[[edges]]
edge_id = "e001"
caller_symbol = "ValidateSpecCall"
caller_file = "impl/connectors/p_conn_orchestrator_spec_core/orch_core_project/orch_core_project.ts"
caller_line = 6
callee_symbol = "ValidateCall"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_conn_orch_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 135
target_end_line = 138

[[edges]]
edge_id = "e002"
caller_symbol = "ValidateSpecReply"
caller_file = "impl/connectors/p_conn_orchestrator_spec_core/orch_core_project/orch_core_project.ts"
caller_line = 7
callee_symbol = "ValidationResult"
callee_site = "ssot_rule_catalog"
bond_id = "ssot_conn_orch_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_rule_catalog/ssot_rule_catalog.ts"
target_start_line = 51
target_end_line = 53

[[edges]]
edge_id = "e003"
caller_symbol = "GetAxiomCatalogReply"
caller_file = "impl/connectors/p_conn_orchestrator_spec_core/orch_core_project/orch_core_project.ts"
caller_line = 9
callee_symbol = "AxiomCatalog"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_conn_orch_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 140
target_end_line = 145

[[edges]]
edge_id = "e004"
caller_symbol = "GetPageCall"
caller_file = "impl/connectors/p_conn_orchestrator_spec_core/orch_core_project/orch_core_project.ts"
caller_line = 10
callee_symbol = "PageRef"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_conn_orch_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 91
target_end_line = 94

[[edges]]
edge_id = "e005"
caller_symbol = "GetPageReply"
caller_file = "impl/connectors/p_conn_orchestrator_spec_core/orch_core_project/orch_core_project.ts"
caller_line = 11
callee_symbol = "ReadResult"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_conn_orch_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 186
target_end_line = 186

[[edges]]
edge_id = "e006"
caller_symbol = "SaveCandidateCall"
caller_file = "impl/connectors/p_conn_orchestrator_spec_core/orch_core_project/orch_core_project.ts"
caller_line = 12
callee_symbol = "CandidateInput"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_conn_orch_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 103
target_end_line = 111

[[edges]]
edge_id = "e007"
caller_symbol = "SaveCandidateReply"
caller_file = "impl/connectors/p_conn_orchestrator_spec_core/orch_core_project/orch_core_project.ts"
caller_line = 13
callee_symbol = "SaveResult"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_conn_orch_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 187
target_end_line = 187

[[edges]]
edge_id = "e008"
caller_symbol = "DiffSpecsCall"
caller_file = "impl/connectors/p_conn_orchestrator_spec_core/orch_core_project/orch_core_project.ts"
caller_line = 14
callee_symbol = "DiffCall"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_conn_orch_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 62
target_end_line = 66

[[edges]]
edge_id = "e009"
caller_symbol = "DiffSpecsReply"
caller_file = "impl/connectors/p_conn_orchestrator_spec_core/orch_core_project/orch_core_project.ts"
caller_line = 15
callee_symbol = "SpecDiff"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_conn_orch_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 53
target_end_line = 59
