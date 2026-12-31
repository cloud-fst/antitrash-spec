[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "gateway_invoke_core.ts"
role = "DOMAIN_CORE"
site_id = "gateway_invoke_core"
human_audit = "PENDING"

[identity.cka_binding]
domain = "gateway"
aggregate = "invoke"
action = "core"

[[allowed_imports]]
target = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_llm_gateway"
reason = "Read-only inert declarations from ssot_axiom_schema."

[[allowed_imports]]
target = "impl/p_ssot/ssot_invoke_contract/ssot_invoke_contract.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_llm_gateway"
reason = "Read-only inert declarations from ssot_invoke_contract."

[[allowed_imports]]
target = "impl/p_llm_gateway/gateway_invoke_port/gateway_invoke_port.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_gateway_invoke_core_to_gateway_invoke_port"
reason = "Intra-plane use of gateway_invoke_port."

[[allowed_imports]]
target = "impl/p_llm_gateway/gateway_provider_port/gateway_provider_port.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_gateway_invoke_core_to_gateway_provider_port"
reason = "Intra-plane use of gateway_provider_port."

[[allowed_imports]]
target = "impl/p_llm_gateway/gateway_route_port/gateway_route_port.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_gateway_invoke_core_to_gateway_route_port"
reason = "Intra-plane use of gateway_route_port."

[[allowed_imports]]
target = "impl/p_llm_gateway/gateway_trace_port/gateway_trace_port.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_gateway_invoke_core_to_gateway_trace_port"
reason = "Intra-plane use of gateway_trace_port."

[[allowed_imports]]
target = "zod"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "External library zod."

[[interfaces]]
symbol = "GatewayError"
inputs = []
outputs = ["GatewayError"]
intent = "Public surface GatewayError of gateway_invoke_core."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "UnmappedRoleError"
inputs = []
outputs = ["UnmappedRoleError"]
intent = "Public surface UnmappedRoleError of gateway_invoke_core."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "createInvoker"
inputs = ["deps: GatewayDeps"]
outputs = ["InvokeStructured"]
intent = "Build invokeStructured over injected ports."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "createWireInvoker"
inputs = ["deps: GatewayDeps"]
outputs = ["InvokeWire"]
intent = "Public surface createWireInvoker of gateway_invoke_core."
requires = []
ensures = []
invariant = []

[algorithm]
strategy = "BOUNDED_ITERATION"
time_complexity = "O(n)"
space_complexity = "O(n)"

[memory_and_effects]
memory_policy = "HEAP_ALLOWED"
ownership_model = "VALUE_COPY"
global_state = "FORBIDDEN"
mutation = "LOCAL_EPHEMERAL"
ambient_io = []
banned_ast = ["SHARED_MUTABLE_GLOBAL", "AMBIENT_IO_CALL", "STDOUT_WRITE"]

[failure_mode]
mode = "THROW_TYPED_ERROR"
error_domain = "GatewayError"
