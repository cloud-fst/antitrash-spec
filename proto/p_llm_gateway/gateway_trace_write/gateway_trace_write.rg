[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "gateway_trace_write.ts"
role = "ADAPTER"
site_id = "gateway_trace_write"
human_audit = "PENDING"

[identity.cka_binding]
domain = "gateway"
aggregate = "trace"
action = "write"

[[allowed_imports]]
target = "impl/p_llm_gateway/gateway_trace_port/gateway_trace_port.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_gateway_trace_write_to_gateway_trace_port"
reason = "Intra-plane use of gateway_trace_port."

[[allowed_imports]]
target = "node:fs"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "External library node:fs."

[[allowed_imports]]
target = "node:path"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "External library node:path."

[[interfaces]]
symbol = "TraceError"
inputs = []
outputs = ["TraceError"]
intent = "Public surface TraceError of gateway_trace_write."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "createTraceSink"
inputs = ["path: string"]
outputs = ["TraceSink"]
intent = "Build an append-only JSONL trace sink."
requires = []
ensures = []
invariant = []

[algorithm]
strategy = "STRAIGHT_LINE_PROJECTION"
time_complexity = "O(n)"
space_complexity = "O(n)"

[memory_and_effects]
memory_policy = "HEAP_ALLOWED"
ownership_model = "VALUE_COPY"
global_state = "FORBIDDEN"
mutation = "LOCAL_EPHEMERAL"
ambient_io = ["FILESYSTEM", "CLOCK_ENTROPY"]
banned_ast = ["SHARED_MUTABLE_GLOBAL", "STDOUT_WRITE"]

[failure_mode]
mode = "THROW_TYPED_ERROR"
error_domain = "TraceError"
