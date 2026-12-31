[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "gateway_invoke_port.ts"
role = "PORT"
site_id = "gateway_invoke_port"
human_audit = "PENDING"

[identity.cka_binding]
domain = "gateway"
aggregate = "invoke"
action = "port"

[[allowed_imports]]
target = "impl/p_ssot/ssot_invoke_contract/ssot_invoke_contract.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_llm_gateway"
reason = "Read-only inert declarations from ssot_invoke_contract."

[[allowed_imports]]
target = "impl/p_llm_gateway/gateway_provider_port/gateway_provider_port.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_gateway_invoke_port_to_gateway_provider_port"
reason = "Intra-plane use of gateway_provider_port."

[[allowed_imports]]
target = "impl/p_llm_gateway/gateway_route_port/gateway_route_port.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_gateway_invoke_port_to_gateway_route_port"
reason = "Intra-plane use of gateway_route_port."

[[allowed_imports]]
target = "impl/p_llm_gateway/gateway_trace_port/gateway_trace_port.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_gateway_invoke_port_to_gateway_trace_port"
reason = "Intra-plane use of gateway_trace_port."

[[allowed_imports]]
target = "zod"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "External library zod."

[[interfaces]]
symbol = "StructuredCall"
inputs = []
outputs = ["StructuredCall"]
intent = "Declaration StructuredCall of gateway_invoke_port."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "StructuredResult"
inputs = []
outputs = ["StructuredResult"]
intent = "Declaration StructuredResult of gateway_invoke_port."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "InvokeStructured"
inputs = []
outputs = ["InvokeStructured"]
intent = "Inert declaration InvokeStructured."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "InvokeWire"
inputs = ["request: InvokeRequest"]
outputs = ["Promise<InvokeResult>"]
intent = "Declaration InvokeWire of gateway_invoke_port."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "GatewayDeps"
inputs = []
outputs = ["GatewayDeps"]
intent = "Declaration GatewayDeps of gateway_invoke_port."
requires = []
ensures = []
invariant = []

[algorithm]
strategy = "DECLARATIVE_DATA_ONLY"
time_complexity = "NOT_APPLICABLE"
space_complexity = "O(1)"

[memory_and_effects]
memory_policy = "NONE"
ownership_model = "SHARED_IMMUTABLE"
global_state = "FORBIDDEN"
mutation = "PURE"
ambient_io = []
banned_ast = ["SHARED_MUTABLE_GLOBAL", "BEHAVIORAL_FUNCTION_BODY", "AMBIENT_IO_CALL", "STDOUT_WRITE"]

[failure_mode]
mode = "NOEXCEPT_TOTAL"
error_domain = "NONE"
