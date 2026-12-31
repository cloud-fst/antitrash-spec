[header]
schema_version = "2.0"
trg_id = "trg_orch_gateway_forward_001"
rg_ref = "proto/connectors/p_conn_orchestrator_llm_gateway/orch_gateway_forward/orch_gateway_forward.rg"
site_id = "orch_gateway_forward"
law_rank = 0
lang = "ts"
source_digest = "sha256:d14cab2287667b57157d475f70db4a70312be2847e7de2ef48c4fdcbd1e312be"

[[edges]]
edge_id = "e001"
caller_symbol = "forwardInvokeStructured"
caller_file = "impl/connectors/p_conn_orchestrator_llm_gateway/orch_gateway_forward/orch_gateway_forward.ts"
caller_line = 6
callee_symbol = "InvokeStructuredCall"
callee_site = "orch_gateway_project"
bond_id = "edge_orch_gateway_forward_to_orch_gateway_project"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/connectors/p_conn_orchestrator_llm_gateway/orch_gateway_project/orch_gateway_project.ts"
target_start_line = 5
target_end_line = 5

[[edges]]
edge_id = "e002"
caller_symbol = "forwardInvokeStructured"
caller_file = "impl/connectors/p_conn_orchestrator_llm_gateway/orch_gateway_forward/orch_gateway_forward.ts"
caller_line = 6
callee_symbol = "InvokeStructuredReply"
callee_site = "orch_gateway_project"
bond_id = "edge_orch_gateway_forward_to_orch_gateway_project"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/connectors/p_conn_orchestrator_llm_gateway/orch_gateway_project/orch_gateway_project.ts"
target_start_line = 6
target_end_line = 6

[[edges]]
edge_id = "e003"
caller_symbol = "forwardInvokeStructured"
caller_file = "impl/connectors/p_conn_orchestrator_llm_gateway/orch_gateway_forward/orch_gateway_forward.ts"
caller_line = 7
callee_symbol = "invokeStructured"
callee_site = "gateway_plane_compose"
bond_id = "@P_conn_orchestrator_llm_gateway"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_llm_gateway/gateway_plane_compose/gateway_plane_compose.ts"
target_start_line = 10
target_end_line = 20
