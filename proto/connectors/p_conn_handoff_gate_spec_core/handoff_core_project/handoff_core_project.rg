[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "handoff_core_project.ts"
role = "PORT"
site_id = "handoff_core_project"
human_audit = "PENDING"

[identity.cka_binding]
domain = "handoff"
aggregate = "core"
action = "project"

[[allowed_imports]]
target = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_conn_handoff_spec_core"
reason = "Inert SpecReadCall and SpecReadResult types."

[[interfaces]]
symbol = "projectSpecRead"
inputs = ["call: SpecReadCall"]
outputs = ["SpecReadCall"]
intent = "Pure projection for readSpec."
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
