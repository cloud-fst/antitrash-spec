[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "handoff_design_project.ts"
role = "PORT"
site_id = "handoff_design_project"
human_audit = "PENDING"

[identity.cka_binding]
domain = "handoff"
aggregate = "design"
action = "project"

[[allowed_imports]]
target = "impl/connectors/p_conn_handoff_gate_design_core/handoff_design_project/handoff_design_project.ts"
source_kind = "LOCAL_SITE"
bond_id = "NONE"
reason = "No cross-site import."

[[interfaces]]
symbol = "projectDesignKey"
inputs = ["designDir: string", "id: string"]
outputs = ["{ readonly design_dir: string; readonly id: string }"]
intent = "Pure projection for design read keys."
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
