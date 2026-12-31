[header]
schema_version = "2.0"
trg_id = "trg_gateway_invoke_core_001"
rg_ref = "proto/p_llm_gateway/gateway_invoke_core/gateway_invoke_core.rg"
site_id = "gateway_invoke_core"
law_rank = 0
lang = "ts"
source_digest = "sha256:97fb87058c7f7dc49470ff7681657dab2832bfd3c4eb3ba004ef127d14ea6383"

[[edges]]
edge_id = "e001"
caller_symbol = "GatewayError"
caller_file = "impl/p_llm_gateway/gateway_invoke_core/gateway_invoke_core.ts"
caller_line = 13
callee_symbol = "GatewayErrorCode"
callee_site = "ssot_invoke_contract"
bond_id = "ssot_llm_gateway"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_invoke_contract/ssot_invoke_contract.ts"
target_start_line = 29
target_end_line = 37

[[edges]]
edge_id = "e002"
caller_symbol = "GatewayError"
caller_file = "impl/p_llm_gateway/gateway_invoke_core/gateway_invoke_core.ts"
caller_line = 15
callee_symbol = "TokenUsage"
callee_site = "ssot_invoke_contract"
bond_id = "ssot_llm_gateway"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_invoke_contract/ssot_invoke_contract.ts"
target_start_line = 8
target_end_line = 11

[[edges]]
edge_id = "e003"
caller_symbol = "createInvoker"
caller_file = "impl/p_llm_gateway/gateway_invoke_core/gateway_invoke_core.ts"
caller_line = 29
callee_symbol = "ProviderFailureKind"
callee_site = "gateway_provider_port"
bond_id = "edge_gateway_invoke_core_to_gateway_provider_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_llm_gateway/gateway_provider_port/gateway_provider_port.ts"
target_start_line = 15
target_end_line = 15

[[edges]]
edge_id = "e004"
caller_symbol = "createInvoker"
caller_file = "impl/p_llm_gateway/gateway_invoke_core/gateway_invoke_core.ts"
caller_line = 29
callee_symbol = "GatewayErrorCode"
callee_site = "ssot_invoke_contract"
bond_id = "ssot_llm_gateway"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_invoke_contract/ssot_invoke_contract.ts"
target_start_line = 29
target_end_line = 37

[[edges]]
edge_id = "e005"
caller_symbol = "createWireInvoker"
caller_file = "impl/p_llm_gateway/gateway_invoke_core/gateway_invoke_core.ts"
caller_line = 55
callee_symbol = "GatewayDeps"
callee_site = "gateway_invoke_port"
bond_id = "edge_gateway_invoke_core_to_gateway_invoke_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_llm_gateway/gateway_invoke_port/gateway_invoke_port.ts"
target_start_line = 28
target_end_line = 34

[[edges]]
edge_id = "e006"
caller_symbol = "createWireInvoker"
caller_file = "impl/p_llm_gateway/gateway_invoke_core/gateway_invoke_core.ts"
caller_line = 55
callee_symbol = "RoleRoute"
callee_site = "gateway_route_port"
bond_id = "edge_gateway_invoke_core_to_gateway_route_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_llm_gateway/gateway_route_port/gateway_route_port.ts"
target_start_line = 13
target_end_line = 15

[[edges]]
edge_id = "e007"
caller_symbol = "createWireInvoker"
caller_file = "impl/p_llm_gateway/gateway_invoke_core/gateway_invoke_core.ts"
caller_line = 57
callee_symbol = "RoleRoute"
callee_site = "gateway_route_port"
bond_id = "edge_gateway_invoke_core_to_gateway_route_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_llm_gateway/gateway_route_port/gateway_route_port.ts"
target_start_line = 13
target_end_line = 15

[[edges]]
edge_id = "e008"
caller_symbol = "createInvoker"
caller_file = "impl/p_llm_gateway/gateway_invoke_core/gateway_invoke_core.ts"
caller_line = 60
callee_symbol = "GatewayDeps"
callee_site = "gateway_invoke_port"
bond_id = "edge_gateway_invoke_core_to_gateway_invoke_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_llm_gateway/gateway_invoke_port/gateway_invoke_port.ts"
target_start_line = 28
target_end_line = 34

[[edges]]
edge_id = "e009"
caller_symbol = "createInvoker"
caller_file = "impl/p_llm_gateway/gateway_invoke_core/gateway_invoke_core.ts"
caller_line = 60
callee_symbol = "StructuredCall"
callee_site = "gateway_invoke_port"
bond_id = "edge_gateway_invoke_core_to_gateway_invoke_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_llm_gateway/gateway_invoke_port/gateway_invoke_port.ts"
target_start_line = 9
target_end_line = 16

[[edges]]
edge_id = "e010"
caller_symbol = "createInvoker"
caller_file = "impl/p_llm_gateway/gateway_invoke_core/gateway_invoke_core.ts"
caller_line = 60
callee_symbol = "StructuredResult"
callee_site = "gateway_invoke_port"
bond_id = "edge_gateway_invoke_core_to_gateway_invoke_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_llm_gateway/gateway_invoke_port/gateway_invoke_port.ts"
target_start_line = 18
target_end_line = 23

[[edges]]
edge_id = "e011"
caller_symbol = "createInvoker"
caller_file = "impl/p_llm_gateway/gateway_invoke_core/gateway_invoke_core.ts"
caller_line = 71
callee_symbol = "TokenUsage"
callee_site = "ssot_invoke_contract"
bond_id = "ssot_llm_gateway"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_invoke_contract/ssot_invoke_contract.ts"
target_start_line = 8
target_end_line = 11

[[edges]]
edge_id = "e012"
caller_symbol = "createInvoker"
caller_file = "impl/p_llm_gateway/gateway_invoke_core/gateway_invoke_core.ts"
caller_line = 73
callee_symbol = "TraceRecord"
callee_site = "gateway_trace_port"
bond_id = "edge_gateway_invoke_core_to_gateway_trace_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_llm_gateway/gateway_trace_port/gateway_trace_port.ts"
target_start_line = 5
target_end_line = 16

[[edges]]
edge_id = "e013"
caller_symbol = "createInvoker"
caller_file = "impl/p_llm_gateway/gateway_invoke_core/gateway_invoke_core.ts"
caller_line = 75
callee_symbol = "GatewayErrorCode"
callee_site = "ssot_invoke_contract"
bond_id = "ssot_llm_gateway"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_invoke_contract/ssot_invoke_contract.ts"
target_start_line = 29
target_end_line = 37

[[edges]]
edge_id = "e014"
caller_symbol = "createInvoker"
caller_file = "impl/p_llm_gateway/gateway_invoke_core/gateway_invoke_core.ts"
caller_line = 85
callee_symbol = "ProviderRequest"
callee_site = "gateway_provider_port"
bond_id = "edge_gateway_invoke_core_to_gateway_provider_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_llm_gateway/gateway_provider_port/gateway_provider_port.ts"
target_start_line = 6
target_end_line = 13

[[edges]]
edge_id = "e015"
caller_symbol = "createInvoker"
caller_file = "impl/p_llm_gateway/gateway_invoke_core/gateway_invoke_core.ts"
caller_line = 118
callee_symbol = "GatewayDeps"
callee_site = "gateway_invoke_port"
bond_id = "edge_gateway_invoke_core_to_gateway_invoke_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_llm_gateway/gateway_invoke_port/gateway_invoke_port.ts"
target_start_line = 28
target_end_line = 34

[[edges]]
edge_id = "e016"
caller_symbol = "createInvoker"
caller_file = "impl/p_llm_gateway/gateway_invoke_core/gateway_invoke_core.ts"
caller_line = 118
callee_symbol = "InvokeStructured"
callee_site = "gateway_invoke_port"
bond_id = "edge_gateway_invoke_core_to_gateway_invoke_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_llm_gateway/gateway_invoke_port/gateway_invoke_port.ts"
target_start_line = 25
target_end_line = 25

[[edges]]
edge_id = "e017"
caller_symbol = "createWireInvoker"
caller_file = "impl/p_llm_gateway/gateway_invoke_core/gateway_invoke_core.ts"
caller_line = 122
callee_symbol = "JsonValue"
callee_site = "ssot_axiom_schema"
bond_id = "ssot_llm_gateway"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 3
target_end_line = 9

[[edges]]
edge_id = "e018"
caller_symbol = "createWireInvoker"
caller_file = "impl/p_llm_gateway/gateway_invoke_core/gateway_invoke_core.ts"
caller_line = 125
callee_symbol = "JsonValue"
callee_site = "ssot_axiom_schema"
bond_id = "ssot_llm_gateway"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 3
target_end_line = 9

[[edges]]
edge_id = "e019"
caller_symbol = "createWireInvoker"
caller_file = "impl/p_llm_gateway/gateway_invoke_core/gateway_invoke_core.ts"
caller_line = 132
callee_symbol = "GatewayDeps"
callee_site = "gateway_invoke_port"
bond_id = "edge_gateway_invoke_core_to_gateway_invoke_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_llm_gateway/gateway_invoke_port/gateway_invoke_port.ts"
target_start_line = 28
target_end_line = 34

[[edges]]
edge_id = "e020"
caller_symbol = "createWireInvoker"
caller_file = "impl/p_llm_gateway/gateway_invoke_core/gateway_invoke_core.ts"
caller_line = 132
callee_symbol = "InvokeWire"
callee_site = "gateway_invoke_port"
bond_id = "edge_gateway_invoke_core_to_gateway_invoke_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_llm_gateway/gateway_invoke_port/gateway_invoke_port.ts"
target_start_line = 26
target_end_line = 26

[[edges]]
edge_id = "e021"
caller_symbol = "createWireInvoker"
caller_file = "impl/p_llm_gateway/gateway_invoke_core/gateway_invoke_core.ts"
caller_line = 133
callee_symbol = "InvokeRequest"
callee_site = "ssot_invoke_contract"
bond_id = "ssot_llm_gateway"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_invoke_contract/ssot_invoke_contract.ts"
target_start_line = 19
target_end_line = 27

[[edges]]
edge_id = "e022"
caller_symbol = "createWireInvoker"
caller_file = "impl/p_llm_gateway/gateway_invoke_core/gateway_invoke_core.ts"
caller_line = 133
callee_symbol = "InvokeResult"
callee_site = "ssot_invoke_contract"
bond_id = "ssot_llm_gateway"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_invoke_contract/ssot_invoke_contract.ts"
target_start_line = 39
target_end_line = 52
