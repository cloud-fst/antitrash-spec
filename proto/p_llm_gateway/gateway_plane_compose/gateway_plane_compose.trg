[header]
schema_version = "2.0"
trg_id = "trg_gateway_plane_compose_001"
rg_ref = "proto/p_llm_gateway/gateway_plane_compose/gateway_plane_compose.rg"
site_id = "gateway_plane_compose"
law_rank = 0
lang = "ts"
source_digest = "sha256:6c2e459ebdab70bf5fca8d8c324dfd348a99ebe62c48c1d2fc0f618205f7467c"

[[edges]]
edge_id = "e001"
caller_symbol = "invokeStructured"
caller_file = "impl/p_llm_gateway/gateway_plane_compose/gateway_plane_compose.ts"
caller_line = 10
callee_symbol = "InvokeWire"
callee_site = "gateway_invoke_port"
bond_id = "edge_gateway_plane_compose_to_gateway_invoke_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_llm_gateway/gateway_invoke_port/gateway_invoke_port.ts"
target_start_line = 26
target_end_line = 26

[[edges]]
edge_id = "e002"
caller_symbol = "invokeStructured"
caller_file = "impl/p_llm_gateway/gateway_plane_compose/gateway_plane_compose.ts"
caller_line = 10
callee_symbol = "InvokeRequest"
callee_site = "ssot_invoke_contract"
bond_id = "ssot_llm_gateway"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_invoke_contract/ssot_invoke_contract.ts"
target_start_line = 19
target_end_line = 27

[[edges]]
edge_id = "e003"
caller_symbol = "invokeStructured"
caller_file = "impl/p_llm_gateway/gateway_plane_compose/gateway_plane_compose.ts"
caller_line = 10
callee_symbol = "InvokeResult"
callee_site = "ssot_invoke_contract"
bond_id = "ssot_llm_gateway"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_invoke_contract/ssot_invoke_contract.ts"
target_start_line = 39
target_end_line = 52

[[edges]]
edge_id = "e004"
caller_symbol = "invokeStructured"
caller_file = "impl/p_llm_gateway/gateway_plane_compose/gateway_plane_compose.ts"
caller_line = 11
callee_symbol = "LOOP_ROLES"
callee_site = "ssot_invoke_contract"
bond_id = "ssot_llm_gateway"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_ssot/ssot_invoke_contract/ssot_invoke_contract.ts"
target_start_line = 5
target_end_line = 5

[[edges]]
edge_id = "e005"
caller_symbol = "invokeStructured"
caller_file = "impl/p_llm_gateway/gateway_plane_compose/gateway_plane_compose.ts"
caller_line = 11
callee_symbol = "UnmappedRoleError"
callee_site = "gateway_invoke_core"
bond_id = "edge_gateway_plane_compose_to_gateway_invoke_core"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_llm_gateway/gateway_invoke_core/gateway_invoke_core.ts"
target_start_line = 22
target_end_line = 27

[[edges]]
edge_id = "e006"
caller_symbol = "invokeStructured"
caller_file = "impl/p_llm_gateway/gateway_plane_compose/gateway_plane_compose.ts"
caller_line = 12
callee_symbol = "InvokeWire"
callee_site = "gateway_invoke_port"
bond_id = "edge_gateway_plane_compose_to_gateway_invoke_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_llm_gateway/gateway_invoke_port/gateway_invoke_port.ts"
target_start_line = 26
target_end_line = 26

[[edges]]
edge_id = "e007"
caller_symbol = "invokeStructured"
caller_file = "impl/p_llm_gateway/gateway_plane_compose/gateway_plane_compose.ts"
caller_line = 14
callee_symbol = "createWireInvoker"
callee_site = "gateway_invoke_core"
bond_id = "edge_gateway_plane_compose_to_gateway_invoke_core"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_llm_gateway/gateway_invoke_core/gateway_invoke_core.ts"
target_start_line = 132
target_end_line = 154

[[edges]]
edge_id = "e008"
caller_symbol = "invokeStructured"
caller_file = "impl/p_llm_gateway/gateway_plane_compose/gateway_plane_compose.ts"
caller_line = 14
callee_symbol = "loadGatewayConfig"
callee_site = "gateway_route_load"
bond_id = "edge_gateway_plane_compose_to_gateway_route_load"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_llm_gateway/gateway_route_load/gateway_route_load.ts"
target_start_line = 55
target_end_line = 65

[[edges]]
edge_id = "e009"
caller_symbol = "invokeStructured"
caller_file = "impl/p_llm_gateway/gateway_plane_compose/gateway_plane_compose.ts"
caller_line = 14
callee_symbol = "callProvider"
callee_site = "gateway_provider_call"
bond_id = "edge_gateway_plane_compose_to_gateway_provider_call"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_llm_gateway/gateway_provider_call/gateway_provider_call.ts"
target_start_line = 74
target_end_line = 74

[[edges]]
edge_id = "e010"
caller_symbol = "invokeStructured"
caller_file = "impl/p_llm_gateway/gateway_plane_compose/gateway_plane_compose.ts"
caller_line = 14
callee_symbol = "createTraceSink"
callee_site = "gateway_trace_write"
bond_id = "edge_gateway_plane_compose_to_gateway_trace_write"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_llm_gateway/gateway_trace_write/gateway_trace_write.ts"
target_start_line = 14
target_end_line = 36

[[edges]]
edge_id = "e011"
caller_symbol = "invokeStructured"
caller_file = "impl/p_llm_gateway/gateway_plane_compose/gateway_plane_compose.ts"
caller_line = 14
callee_symbol = "now"
callee_site = "gateway_provider_call"
bond_id = "edge_gateway_plane_compose_to_gateway_provider_call"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_llm_gateway/gateway_provider_call/gateway_provider_call.ts"
target_start_line = 75
target_end_line = 75

[[edges]]
edge_id = "e012"
caller_symbol = "invokeStructured"
caller_file = "impl/p_llm_gateway/gateway_plane_compose/gateway_plane_compose.ts"
caller_line = 14
callee_symbol = "sleep"
callee_site = "gateway_provider_call"
bond_id = "edge_gateway_plane_compose_to_gateway_provider_call"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_llm_gateway/gateway_provider_call/gateway_provider_call.ts"
target_start_line = 76
target_end_line = 76

[[edges]]
edge_id = "e013"
caller_symbol = "invokeStructured"
caller_file = "impl/p_llm_gateway/gateway_plane_compose/gateway_plane_compose.ts"
caller_line = 16
callee_symbol = "GatewayConfigError"
callee_site = "gateway_route_load"
bond_id = "edge_gateway_plane_compose_to_gateway_route_load"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_llm_gateway/gateway_route_load/gateway_route_load.ts"
target_start_line = 9
target_end_line = 14
