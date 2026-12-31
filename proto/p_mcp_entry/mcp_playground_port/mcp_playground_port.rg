[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "mcp_playground_port.ts"
role = "PORT"
site_id = "mcp_playground_port"
human_audit = "PENDING"

[identity.cka_binding]
domain = "mcp"
aggregate = "playground"
action = "port"

[[allowed_imports]]
target = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_mcp_entry"
reason = "Inert SSOT reference via ssot_mcp_entry."

[[interfaces]]
symbol = "IndexPageView"
inputs = []
outputs = ["IndexPageView"]
intent = "Page identifiers listed on the index page."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "PlaygroundPageView"
inputs = []
outputs = ["PlaygroundPageView"]
intent = "Bound page_id and whether recorded rounds exist."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "RoundUpdatedEvent"
inputs = []
outputs = ["RoundUpdatedEvent"]
intent = "SSE round_updated payload."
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
