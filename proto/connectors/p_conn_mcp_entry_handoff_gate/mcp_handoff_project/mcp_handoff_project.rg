[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "mcp_handoff_project.ts"
role = "PORT"
site_id = "mcp_handoff_project"
human_audit = "PENDING"

[identity.cka_binding]
domain = "mcp"
aggregate = "handoff"
action = "project"

[[allowed_imports]]
target = "impl/p_ssot/ssot_handoff_contract/ssot_handoff_contract.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_conn_mcp_handoff_gate"
reason = "Inert handoff contract types."

[[interfaces]]
symbol = "projectJoinVerify"
inputs = ["call: JoinVerifyCall"]
outputs = ["JoinVerifyCall"]
intent = "Pure projection for verifyHandoffJoin."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "projectHandoffRead"
inputs = ["call: HandoffReadCall"]
outputs = ["HandoffReadCall"]
intent = "Pure projection for readHandoffBundle."
requires = []
ensures = []
invariant = []

[algorithm]
strategy = "STRAIGHT_LINE_PROJECTION"
time_complexity = "O(1)"
space_complexity = "O(1)"

[memory_and_effects]
memory_policy = "HEAP_ALLOWED"
ownership_model = "VALUE_COPY"
global_state = "FORBIDDEN"
mutation = "PURE"
ambient_io = []
banned_ast = ["SHARED_MUTABLE_GLOBAL", "AMBIENT_IO_CALL", "STDOUT_WRITE"]

[failure_mode]
mode = "NOEXCEPT_TOTAL"
error_domain = "NONE"
