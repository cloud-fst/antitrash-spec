[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "gateway_provider_call.ts"
role = "ADAPTER"
site_id = "gateway_provider_call"
human_audit = "PENDING"

[identity.cka_binding]
domain = "gateway"
aggregate = "provider"
action = "call"

[[allowed_imports]]
target = "impl/p_llm_gateway/gateway_provider_port/gateway_provider_port.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_gateway_provider_call_to_gateway_provider_port"
reason = "Intra-plane use of gateway_provider_port."

[[allowed_imports]]
target = "impl/p_llm_gateway/gateway_route_port/gateway_route_port.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_gateway_provider_call_to_gateway_route_port"
reason = "Intra-plane use of gateway_route_port."

[[allowed_imports]]
target = "@ai-sdk/anthropic"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "External library @ai-sdk/anthropic."

[[allowed_imports]]
target = "@ai-sdk/google"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "External library @ai-sdk/google."

[[allowed_imports]]
target = "@ai-sdk/openai"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "External library @ai-sdk/openai."

[[allowed_imports]]
target = "ai"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "External library ai."

[[interfaces]]
symbol = "UnmappedProviderError"
inputs = []
outputs = ["UnmappedProviderError"]
intent = "Public surface UnmappedProviderError of gateway_provider_call."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "createProviderCall"
inputs = ["env: Readonly<Record<string, string | undefined>>"]
outputs = ["ProviderCall"]
intent = "Public surface createProviderCall of gateway_provider_call."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "callProvider"
inputs = ["call: ProviderRequest"]
outputs = ["Promise<ProviderResponse>"]
intent = "Send one stateless provider call."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "now"
inputs = []
outputs = ["number"]
intent = "Public surface now of gateway_provider_call."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "sleep"
inputs = ["ms: number"]
outputs = ["Promise<void>"]
intent = "Public surface sleep of gateway_provider_call."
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
ambient_io = ["NETWORK", "CLOCK_ENTROPY", "PROCESS_ENV"]
banned_ast = ["SHARED_MUTABLE_GLOBAL", "STDOUT_WRITE"]

[failure_mode]
mode = "RETURN_STATUS"
error_domain = "ProviderResponse"
