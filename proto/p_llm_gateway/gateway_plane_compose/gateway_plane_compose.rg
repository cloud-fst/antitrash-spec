[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "gateway_plane_compose.ts"
role = "ADAPTER"
site_id = "gateway_plane_compose"
human_audit = "PENDING"

[identity.cka_binding]
domain = "gateway"
aggregate = "plane"
action = "compose"

[[allowed_imports]]
target = "impl/p_ssot/ssot_invoke_contract/ssot_invoke_contract.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_llm_gateway"
reason = "Read-only inert declarations from ssot_invoke_contract."

[[allowed_imports]]
target = "impl/p_llm_gateway/gateway_invoke_core/gateway_invoke_core.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_gateway_plane_compose_to_gateway_invoke_core"
reason = "Intra-plane use of gateway_invoke_core."

[[allowed_imports]]
target = "impl/p_llm_gateway/gateway_invoke_port/gateway_invoke_port.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_gateway_plane_compose_to_gateway_invoke_port"
reason = "Intra-plane use of gateway_invoke_port."

[[allowed_imports]]
target = "impl/p_llm_gateway/gateway_provider_call/gateway_provider_call.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_gateway_plane_compose_to_gateway_provider_call"
reason = "Intra-plane use of gateway_provider_call."

[[allowed_imports]]
target = "impl/p_llm_gateway/gateway_route_load/gateway_route_load.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_gateway_plane_compose_to_gateway_route_load"
reason = "Intra-plane use of gateway_route_load."

[[allowed_imports]]
target = "impl/p_llm_gateway/gateway_trace_write/gateway_trace_write.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_gateway_plane_compose_to_gateway_trace_write"
reason = "Intra-plane use of gateway_trace_write."

[[interfaces]]
symbol = "invokeStructured"
inputs = ["request: InvokeRequest"]
outputs = ["Promise<InvokeResult>"]
intent = "Sole upward gateway surface."
requires = []
ensures = []
invariant = []

[algorithm]
strategy = "DELEGATE_FORWARD"
time_complexity = "O(n)"
space_complexity = "O(n)"

[memory_and_effects]
memory_policy = "HEAP_ALLOWED"
ownership_model = "VALUE_COPY"
global_state = "FORBIDDEN"
mutation = "LOCAL_EPHEMERAL"
ambient_io = []
banned_ast = ["SHARED_MUTABLE_GLOBAL", "STDOUT_WRITE"]

[failure_mode]
mode = "RETURN_STATUS"
error_domain = "InvokeResult"
