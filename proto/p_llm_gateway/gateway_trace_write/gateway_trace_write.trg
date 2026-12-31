[header]
schema_version = "2.0"
trg_id = "trg_gateway_trace_write_001"
rg_ref = "proto/p_llm_gateway/gateway_trace_write/gateway_trace_write.rg"
site_id = "gateway_trace_write"
law_rank = 0
lang = "ts"
source_digest = "sha256:7adb1e9c1b14fdbfaa49ed43f3bdc7edd3047e5717a09977696e8f8d4a5f0b1f"

[[edges]]
edge_id = "e001"
caller_symbol = "createTraceSink"
caller_file = "impl/p_llm_gateway/gateway_trace_write/gateway_trace_write.ts"
caller_line = 14
callee_symbol = "TraceSink"
callee_site = "gateway_trace_port"
bond_id = "edge_gateway_trace_write_to_gateway_trace_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_llm_gateway/gateway_trace_port/gateway_trace_port.ts"
target_start_line = 18
target_end_line = 18

[[edges]]
edge_id = "e002"
caller_symbol = "createTraceSink"
caller_file = "impl/p_llm_gateway/gateway_trace_write/gateway_trace_write.ts"
caller_line = 15
callee_symbol = "TraceRecord"
callee_site = "gateway_trace_port"
bond_id = "edge_gateway_trace_write_to_gateway_trace_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_llm_gateway/gateway_trace_port/gateway_trace_port.ts"
target_start_line = 5
target_end_line = 16
