[header]
schema_version = "2.0"
trg_id = "trg_gateway_provider_call_001"
rg_ref = "proto/p_llm_gateway/gateway_provider_call/gateway_provider_call.rg"
site_id = "gateway_provider_call"
law_rank = 0
lang = "ts"
source_digest = "sha256:22aad314f514cd423ae361ec587928c39349f80e4cc0c2a390f4e1ff5d78a5e3"

[[edges]]
edge_id = "e001"
caller_symbol = "createProviderCall"
caller_file = "impl/p_llm_gateway/gateway_provider_call/gateway_provider_call.ts"
caller_line = 19
callee_symbol = "ProviderKind"
callee_site = "gateway_route_port"
bond_id = "edge_gateway_provider_call_to_gateway_route_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_llm_gateway/gateway_route_port/gateway_route_port.ts"
target_start_line = 5
target_end_line = 5

[[edges]]
edge_id = "e002"
caller_symbol = "createProviderCall"
caller_file = "impl/p_llm_gateway/gateway_provider_call/gateway_provider_call.ts"
caller_line = 27
callee_symbol = "ProviderFailureKind"
callee_site = "gateway_provider_port"
bond_id = "edge_gateway_provider_call_to_gateway_provider_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_llm_gateway/gateway_provider_port/gateway_provider_port.ts"
target_start_line = 15
target_end_line = 15

[[edges]]
edge_id = "e003"
caller_symbol = "createProviderCall"
caller_file = "impl/p_llm_gateway/gateway_provider_call/gateway_provider_call.ts"
caller_line = 27
callee_symbol = "ProviderResponse"
callee_site = "gateway_provider_port"
bond_id = "edge_gateway_provider_call_to_gateway_provider_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_llm_gateway/gateway_provider_port/gateway_provider_port.ts"
target_start_line = 17
target_end_line = 19

[[edges]]
edge_id = "e004"
caller_symbol = "createProviderCall"
caller_file = "impl/p_llm_gateway/gateway_provider_call/gateway_provider_call.ts"
caller_line = 30
callee_symbol = "ProviderRequest"
callee_site = "gateway_provider_port"
bond_id = "edge_gateway_provider_call_to_gateway_provider_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_llm_gateway/gateway_provider_port/gateway_provider_port.ts"
target_start_line = 6
target_end_line = 13

[[edges]]
edge_id = "e005"
caller_symbol = "createProviderCall"
caller_file = "impl/p_llm_gateway/gateway_provider_call/gateway_provider_call.ts"
caller_line = 30
callee_symbol = "ProviderResponse"
callee_site = "gateway_provider_port"
bond_id = "edge_gateway_provider_call_to_gateway_provider_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_llm_gateway/gateway_provider_port/gateway_provider_port.ts"
target_start_line = 17
target_end_line = 19

[[edges]]
edge_id = "e006"
caller_symbol = "createProviderCall"
caller_file = "impl/p_llm_gateway/gateway_provider_call/gateway_provider_call.ts"
caller_line = 41
callee_symbol = "RoleRoute"
callee_site = "gateway_route_port"
bond_id = "edge_gateway_provider_call_to_gateway_route_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_llm_gateway/gateway_route_port/gateway_route_port.ts"
target_start_line = 13
target_end_line = 15

[[edges]]
edge_id = "e007"
caller_symbol = "createProviderCall"
caller_file = "impl/p_llm_gateway/gateway_provider_call/gateway_provider_call.ts"
caller_line = 46
callee_symbol = "ProviderCall"
callee_site = "gateway_provider_port"
bond_id = "edge_gateway_provider_call_to_gateway_provider_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_llm_gateway/gateway_provider_port/gateway_provider_port.ts"
target_start_line = 21
target_end_line = 21

[[edges]]
edge_id = "e008"
caller_symbol = "callProvider"
caller_file = "impl/p_llm_gateway/gateway_provider_call/gateway_provider_call.ts"
caller_line = 74
callee_symbol = "ProviderCall"
callee_site = "gateway_provider_port"
bond_id = "edge_gateway_provider_call_to_gateway_provider_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_llm_gateway/gateway_provider_port/gateway_provider_port.ts"
target_start_line = 21
target_end_line = 21

[[edges]]
edge_id = "e009"
caller_symbol = "now"
caller_file = "impl/p_llm_gateway/gateway_provider_call/gateway_provider_call.ts"
caller_line = 75
callee_symbol = "Clock"
callee_site = "gateway_provider_port"
bond_id = "edge_gateway_provider_call_to_gateway_provider_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_llm_gateway/gateway_provider_port/gateway_provider_port.ts"
target_start_line = 22
target_end_line = 22

[[edges]]
edge_id = "e010"
caller_symbol = "sleep"
caller_file = "impl/p_llm_gateway/gateway_provider_call/gateway_provider_call.ts"
caller_line = 76
callee_symbol = "Sleep"
callee_site = "gateway_provider_port"
bond_id = "edge_gateway_provider_call_to_gateway_provider_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_llm_gateway/gateway_provider_port/gateway_provider_port.ts"
target_start_line = 23
target_end_line = 23
