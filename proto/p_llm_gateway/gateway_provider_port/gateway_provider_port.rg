[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "gateway_provider_port.ts"
role = "PORT"
site_id = "gateway_provider_port"
human_audit = "PENDING"

[identity.cka_binding]
domain = "gateway"
aggregate = "provider"
action = "port"

[[allowed_imports]]
target = "impl/p_ssot/ssot_invoke_contract/ssot_invoke_contract.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_llm_gateway"
reason = "Read-only inert declarations from ssot_invoke_contract."

[[allowed_imports]]
target = "impl/p_llm_gateway/gateway_route_port/gateway_route_port.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_gateway_provider_port_to_gateway_route_port"
reason = "Intra-plane use of gateway_route_port."

[[interfaces]]
symbol = "ProviderRequest"
inputs = []
outputs = ["ProviderRequest"]
intent = "Declaration ProviderRequest of gateway_provider_port."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "ProviderFailureKind"
inputs = []
outputs = ["ProviderFailureKind"]
intent = "Declaration ProviderFailureKind of gateway_provider_port."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "ProviderResponse"
inputs = []
outputs = ["ProviderResponse"]
intent = "Declaration ProviderResponse of gateway_provider_port."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "ProviderCall"
inputs = []
outputs = ["ProviderCall"]
intent = "Inert declaration ProviderCall."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "Clock"
inputs = []
outputs = ["number"]
intent = "Declaration Clock of gateway_provider_port."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "Sleep"
inputs = ["ms: number"]
outputs = ["Promise<void>"]
intent = "Declaration Sleep of gateway_provider_port."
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
