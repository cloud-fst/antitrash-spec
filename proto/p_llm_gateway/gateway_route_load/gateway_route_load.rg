[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "gateway_route_load.ts"
role = "ADAPTER"
site_id = "gateway_route_load"
human_audit = "PENDING"

[identity.cka_binding]
domain = "gateway"
aggregate = "route"
action = "load"

[[allowed_imports]]
target = "impl/p_ssot/ssot_invoke_contract/ssot_invoke_contract.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_llm_gateway"
reason = "Read-only inert declarations from ssot_invoke_contract."

[[allowed_imports]]
target = "impl/p_llm_gateway/gateway_route_port/gateway_route_port.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_gateway_route_load_to_gateway_route_port"
reason = "Intra-plane use of gateway_route_port."

[[allowed_imports]]
target = "impl/p_llm_gateway/gateway_route_load/models.example.json"
source_kind = "SAME_PLANE_HOST_DATA"
bond_id = "edge_gateway_route_load_to_gateway_route_port"
reason = "Sole owner of closed-schema data models.example.json."

[[allowed_imports]]
target = "node:fs"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "External library node:fs."

[[allowed_imports]]
target = "zod"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "External library zod."

[[interfaces]]
symbol = "GatewayConfigError"
inputs = []
outputs = ["GatewayConfigError"]
intent = "Public surface GatewayConfigError of gateway_route_load."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "parseGatewayConfig"
inputs = ["raw: unknown"]
outputs = ["GatewayConfig"]
intent = "Public surface parseGatewayConfig of gateway_route_load."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "exampleGatewayConfig"
inputs = []
outputs = ["GatewayConfig"]
intent = "Public surface exampleGatewayConfig of gateway_route_load."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "loadGatewayConfig"
inputs = []
outputs = ["GatewayConfig"]
intent = "Load and check the operator routing config."
requires = []
ensures = []
invariant = []

[algorithm]
strategy = "KEYED_LOOKUP"
time_complexity = "O(n)"
space_complexity = "O(n)"

[memory_and_effects]
memory_policy = "HEAP_ALLOWED"
ownership_model = "VALUE_COPY"
global_state = "FORBIDDEN"
mutation = "LOCAL_EPHEMERAL"
ambient_io = ["FILESYSTEM", "PROCESS_ENV"]
banned_ast = ["SHARED_MUTABLE_GLOBAL", "STDOUT_WRITE"]

[failure_mode]
mode = "THROW_TYPED_ERROR"
error_domain = "GatewayConfigError"
