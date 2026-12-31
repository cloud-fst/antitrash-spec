[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "gateway_trace_port.ts"
role = "PORT"
site_id = "gateway_trace_port"
human_audit = "PENDING"

[identity.cka_binding]
domain = "gateway"
aggregate = "trace"
action = "port"

[[allowed_imports]]
target = "impl/p_ssot/ssot_invoke_contract/ssot_invoke_contract.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_llm_gateway"
reason = "Read-only inert declarations from ssot_invoke_contract."

[[interfaces]]
symbol = "TraceRecord"
inputs = []
outputs = ["TraceRecord"]
intent = "Declaration TraceRecord of gateway_trace_port."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "TraceSink"
inputs = []
outputs = ["TraceSink"]
intent = "Inert declaration TraceSink."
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
