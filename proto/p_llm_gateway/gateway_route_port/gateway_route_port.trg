[header]
schema_version = "2.0"
trg_id = "trg_gateway_route_port_001"
rg_ref = "proto/p_llm_gateway/gateway_route_port/gateway_route_port.rg"
site_id = "gateway_route_port"
law_rank = 0
lang = "ts"
source_digest = "sha256:7685b4238191a967fba96a4c0c27721af3c6c42474c21d8746580fc7fa6f773d"

[[edges]]
edge_id = "e001"
caller_symbol = "GatewayConfig"
caller_file = "impl/p_llm_gateway/gateway_route_port/gateway_route_port.ts"
caller_line = 28
callee_symbol = "LoopRole"
callee_site = "ssot_invoke_contract"
bond_id = "ssot_llm_gateway"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_invoke_contract/ssot_invoke_contract.ts"
target_start_line = 6
target_end_line = 6
