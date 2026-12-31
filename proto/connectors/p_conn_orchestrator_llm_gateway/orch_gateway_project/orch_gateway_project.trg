[header]
schema_version = "2.0"
trg_id = "trg_orch_gateway_project_001"
rg_ref = "proto/connectors/p_conn_orchestrator_llm_gateway/orch_gateway_project/orch_gateway_project.rg"
site_id = "orch_gateway_project"
law_rank = 0
lang = "ts"
source_digest = "sha256:5b6c72a7cc08f48f5aebe03d4dd4080ccf6266fa1192099722343af1d5c04f73"

[[edges]]
edge_id = "e001"
caller_symbol = "InvokeStructuredCall"
caller_file = "impl/connectors/p_conn_orchestrator_llm_gateway/orch_gateway_project/orch_gateway_project.ts"
caller_line = 5
callee_symbol = "InvokeRequest"
callee_site = "ssot_invoke_contract"
bond_id = "ssot_conn_orch_gateway"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_invoke_contract/ssot_invoke_contract.ts"
target_start_line = 19
target_end_line = 27

[[edges]]
edge_id = "e002"
caller_symbol = "InvokeStructuredReply"
caller_file = "impl/connectors/p_conn_orchestrator_llm_gateway/orch_gateway_project/orch_gateway_project.ts"
caller_line = 6
callee_symbol = "InvokeResult"
callee_site = "ssot_invoke_contract"
bond_id = "ssot_conn_orch_gateway"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_invoke_contract/ssot_invoke_contract.ts"
target_start_line = 39
target_end_line = 52
