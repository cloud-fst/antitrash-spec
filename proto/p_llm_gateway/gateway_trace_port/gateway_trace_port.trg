[header]
schema_version = "2.0"
trg_id = "trg_gateway_trace_port_001"
rg_ref = "proto/p_llm_gateway/gateway_trace_port/gateway_trace_port.rg"
site_id = "gateway_trace_port"
law_rank = 0
lang = "ts"
source_digest = "sha256:72ab04b39e531f0b3ea5331ef278408f6fd6dd92f08613957862f1612f09a94e"

[[edges]]
edge_id = "e001"
caller_symbol = "TraceRecord"
caller_file = "impl/p_llm_gateway/gateway_trace_port/gateway_trace_port.ts"
caller_line = 6
callee_symbol = "LoopRole"
callee_site = "ssot_invoke_contract"
bond_id = "ssot_llm_gateway"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_invoke_contract/ssot_invoke_contract.ts"
target_start_line = 6
target_end_line = 6

[[edges]]
edge_id = "e002"
caller_symbol = "TraceRecord"
caller_file = "impl/p_llm_gateway/gateway_trace_port/gateway_trace_port.ts"
caller_line = 15
callee_symbol = "GatewayErrorCode"
callee_site = "ssot_invoke_contract"
bond_id = "ssot_llm_gateway"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_invoke_contract/ssot_invoke_contract.ts"
target_start_line = 29
target_end_line = 37
