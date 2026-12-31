[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "orch_gateway_project.ts"
role = "PORT"
site_id = "orch_gateway_project"
human_audit = "PENDING"

[identity.cka_binding]
domain = "orch"
aggregate = "gateway"
action = "project"

[[allowed_imports]]
target = "impl/p_ssot/ssot_invoke_contract/ssot_invoke_contract.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_conn_orch_gateway"
reason = "Read-only inert declarations from ssot_invoke_contract."

[[interfaces]]
symbol = "InvokeStructuredCall"
inputs = []
outputs = ["InvokeStructuredCall"]
intent = "Forward tructuredCall to @P_llm_gateway."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "InvokeStructuredReply"
inputs = []
outputs = ["InvokeStructuredReply"]
intent = "Forward tructuredReply to @P_llm_gateway."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "WireCall"
inputs = []
outputs = ["WireCall"]
intent = "Inert declaration WireCall."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "WireReply"
inputs = []
outputs = ["WireReply"]
intent = "Forward ly to @P_llm_gateway."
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
