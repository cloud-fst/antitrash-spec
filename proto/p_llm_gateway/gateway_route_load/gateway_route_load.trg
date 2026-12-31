[header]
schema_version = "2.0"
trg_id = "trg_gateway_route_load_001"
rg_ref = "proto/p_llm_gateway/gateway_route_load/gateway_route_load.rg"
site_id = "gateway_route_load"
law_rank = 0
lang = "ts"
source_digest = "sha256:459e538da8757fe5b9bc438c9dbd8c18165a40136aa05b054635ff6e0dcfaf46"

[[edges]]
edge_id = "e001"
caller_symbol = "parseGatewayConfig"
caller_file = "impl/p_llm_gateway/gateway_route_load/gateway_route_load.ts"
caller_line = 27
callee_symbol = "LOOP_ROLES"
callee_site = "ssot_invoke_contract"
bond_id = "ssot_llm_gateway"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_ssot/ssot_invoke_contract/ssot_invoke_contract.ts"
target_start_line = 5
target_end_line = 5

[[edges]]
edge_id = "e002"
caller_symbol = "parseGatewayConfig"
caller_file = "impl/p_llm_gateway/gateway_route_load/gateway_route_load.ts"
caller_line = 41
callee_symbol = "GatewayConfig"
callee_site = "gateway_route_port"
bond_id = "edge_gateway_route_load_to_gateway_route_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_llm_gateway/gateway_route_port/gateway_route_port.ts"
target_start_line = 27
target_end_line = 30

[[edges]]
edge_id = "e003"
caller_symbol = "exampleGatewayConfig"
caller_file = "impl/p_llm_gateway/gateway_route_load/gateway_route_load.ts"
caller_line = 49
callee_symbol = "GatewayConfig"
callee_site = "gateway_route_port"
bond_id = "edge_gateway_route_load_to_gateway_route_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_llm_gateway/gateway_route_port/gateway_route_port.ts"
target_start_line = 27
target_end_line = 30

[[edges]]
edge_id = "e004"
caller_symbol = "exampleGatewayConfig"
caller_file = "impl/p_llm_gateway/gateway_route_load/gateway_route_load.ts"
caller_line = 50
callee_symbol = "example"
callee_site = "models.example"
bond_id = "edge_gateway_route_load_to_gateway_route_port"
resolution = "explicit"
mechanism = "static_data_bind"
target_file = "impl/p_llm_gateway/gateway_route_load/models.example.json"
target_start_line = 1
target_end_line = 16

[[edges]]
edge_id = "e005"
caller_symbol = "loadGatewayConfig"
caller_file = "impl/p_llm_gateway/gateway_route_load/gateway_route_load.ts"
caller_line = 53
callee_symbol = "example"
callee_site = "models.example"
bond_id = "edge_gateway_route_load_to_gateway_route_port"
resolution = "explicit"
mechanism = "static_data_bind"
target_file = "impl/p_llm_gateway/gateway_route_load/models.example.json"
target_start_line = 1
target_end_line = 16

[[edges]]
edge_id = "e006"
caller_symbol = "loadGatewayConfig"
caller_file = "impl/p_llm_gateway/gateway_route_load/gateway_route_load.ts"
caller_line = 55
callee_symbol = "GatewayConfig"
callee_site = "gateway_route_port"
bond_id = "edge_gateway_route_load_to_gateway_route_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_llm_gateway/gateway_route_port/gateway_route_port.ts"
target_start_line = 27
target_end_line = 30
