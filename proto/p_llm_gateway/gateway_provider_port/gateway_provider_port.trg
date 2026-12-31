[header]
schema_version = "2.0"
trg_id = "trg_gateway_provider_port_001"
rg_ref = "proto/p_llm_gateway/gateway_provider_port/gateway_provider_port.rg"
site_id = "gateway_provider_port"
law_rank = 0
lang = "ts"
source_digest = "sha256:a875ee03a6aab218c29ad0adb5bbc85e6c0ed79a57d2c3958297ccd755761ff4"

[[edges]]
edge_id = "e001"
caller_symbol = "ProviderRequest"
caller_file = "impl/p_llm_gateway/gateway_provider_port/gateway_provider_port.ts"
caller_line = 7
callee_symbol = "RoleRoute"
callee_site = "gateway_route_port"
bond_id = "edge_gateway_provider_port_to_gateway_route_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_llm_gateway/gateway_route_port/gateway_route_port.ts"
target_start_line = 13
target_end_line = 15

[[edges]]
edge_id = "e002"
caller_symbol = "ProviderResponse"
caller_file = "impl/p_llm_gateway/gateway_provider_port/gateway_provider_port.ts"
caller_line = 18
callee_symbol = "TokenUsage"
callee_site = "ssot_invoke_contract"
bond_id = "ssot_llm_gateway"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_invoke_contract/ssot_invoke_contract.ts"
target_start_line = 8
target_end_line = 11
