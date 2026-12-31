[header]
schema_version = "2.0"
trg_id = "trg_gateway_invoke_port_001"
rg_ref = "proto/p_llm_gateway/gateway_invoke_port/gateway_invoke_port.rg"
site_id = "gateway_invoke_port"
law_rank = 0
lang = "ts"
source_digest = "sha256:89a49f9655214589ea43b8cd1fcd77a50740f8dcc4fd3d66c9b2c18d1054e16b"

[[edges]]
edge_id = "e001"
caller_symbol = "StructuredCall"
caller_file = "impl/p_llm_gateway/gateway_invoke_port/gateway_invoke_port.ts"
caller_line = 10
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
caller_symbol = "StructuredCall"
caller_file = "impl/p_llm_gateway/gateway_invoke_port/gateway_invoke_port.ts"
caller_line = 15
callee_symbol = "RunBudget"
callee_site = "ssot_invoke_contract"
bond_id = "ssot_llm_gateway"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_invoke_contract/ssot_invoke_contract.ts"
target_start_line = 14
target_end_line = 17

[[edges]]
edge_id = "e003"
caller_symbol = "StructuredResult"
caller_file = "impl/p_llm_gateway/gateway_invoke_port/gateway_invoke_port.ts"
caller_line = 20
callee_symbol = "TokenUsage"
callee_site = "ssot_invoke_contract"
bond_id = "ssot_llm_gateway"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_invoke_contract/ssot_invoke_contract.ts"
target_start_line = 8
target_end_line = 11

[[edges]]
edge_id = "e004"
caller_symbol = "InvokeWire"
caller_file = "impl/p_llm_gateway/gateway_invoke_port/gateway_invoke_port.ts"
caller_line = 26
callee_symbol = "InvokeRequest"
callee_site = "ssot_invoke_contract"
bond_id = "ssot_llm_gateway"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_invoke_contract/ssot_invoke_contract.ts"
target_start_line = 19
target_end_line = 27

[[edges]]
edge_id = "e005"
caller_symbol = "InvokeWire"
caller_file = "impl/p_llm_gateway/gateway_invoke_port/gateway_invoke_port.ts"
caller_line = 26
callee_symbol = "InvokeResult"
callee_site = "ssot_invoke_contract"
bond_id = "ssot_llm_gateway"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_invoke_contract/ssot_invoke_contract.ts"
target_start_line = 39
target_end_line = 52

[[edges]]
edge_id = "e006"
caller_symbol = "GatewayDeps"
caller_file = "impl/p_llm_gateway/gateway_invoke_port/gateway_invoke_port.ts"
caller_line = 29
callee_symbol = "GatewayConfig"
callee_site = "gateway_route_port"
bond_id = "edge_gateway_invoke_port_to_gateway_route_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_llm_gateway/gateway_route_port/gateway_route_port.ts"
target_start_line = 27
target_end_line = 30

[[edges]]
edge_id = "e007"
caller_symbol = "GatewayDeps"
caller_file = "impl/p_llm_gateway/gateway_invoke_port/gateway_invoke_port.ts"
caller_line = 30
callee_symbol = "ProviderCall"
callee_site = "gateway_provider_port"
bond_id = "edge_gateway_invoke_port_to_gateway_provider_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_llm_gateway/gateway_provider_port/gateway_provider_port.ts"
target_start_line = 21
target_end_line = 21

[[edges]]
edge_id = "e008"
caller_symbol = "GatewayDeps"
caller_file = "impl/p_llm_gateway/gateway_invoke_port/gateway_invoke_port.ts"
caller_line = 31
callee_symbol = "TraceSink"
callee_site = "gateway_trace_port"
bond_id = "edge_gateway_invoke_port_to_gateway_trace_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_llm_gateway/gateway_trace_port/gateway_trace_port.ts"
target_start_line = 18
target_end_line = 18

[[edges]]
edge_id = "e009"
caller_symbol = "GatewayDeps"
caller_file = "impl/p_llm_gateway/gateway_invoke_port/gateway_invoke_port.ts"
caller_line = 32
callee_symbol = "Clock"
callee_site = "gateway_provider_port"
bond_id = "edge_gateway_invoke_port_to_gateway_provider_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_llm_gateway/gateway_provider_port/gateway_provider_port.ts"
target_start_line = 22
target_end_line = 22

[[edges]]
edge_id = "e010"
caller_symbol = "GatewayDeps"
caller_file = "impl/p_llm_gateway/gateway_invoke_port/gateway_invoke_port.ts"
caller_line = 33
callee_symbol = "Sleep"
callee_site = "gateway_provider_port"
bond_id = "edge_gateway_invoke_port_to_gateway_provider_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_llm_gateway/gateway_provider_port/gateway_provider_port.ts"
target_start_line = 23
target_end_line = 23
