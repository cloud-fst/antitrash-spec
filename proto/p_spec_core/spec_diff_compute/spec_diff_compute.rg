[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "spec_diff_compute.ts"
role = "DOMAIN_CORE"
site_id = "spec_diff_compute"
human_audit = "PENDING"

[identity.cka_binding]
domain = "spec"
aggregate = "diff"
action = "compute"

[[allowed_imports]]
target = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_spec_core"
reason = "Read-only inert declarations from ssot_axiom_schema."

[[allowed_imports]]
target = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_spec_core"
reason = "Read-only inert declarations from ssot_mcp_contract."

[[interfaces]]
symbol = "computeDiff"
inputs = ["before: LivingSpec | null", "after: LivingSpec"]
outputs = ["SpecDiff"]
intent = "Compute a deterministic structural diff."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "computeStructuralDiff"
inputs = ["pageId: string", "before: JsonValue | null", "after: JsonValue"]
outputs = ["SpecDiff"]
intent = "Structural diff over any JSON value; incomplete specs never throw."
requires = []
ensures = []
invariant = []

[algorithm]
strategy = "GRAPH_TRAVERSAL"
time_complexity = "O(n)"
space_complexity = "O(n)"

[memory_and_effects]
memory_policy = "HEAP_ALLOWED"
ownership_model = "VALUE_COPY"
global_state = "FORBIDDEN"
mutation = "LOCAL_EPHEMERAL"
ambient_io = []
banned_ast = ["SHARED_MUTABLE_GLOBAL", "AMBIENT_IO_CALL", "STDOUT_WRITE"]

[failure_mode]
mode = "NOEXCEPT_TOTAL"
error_domain = "NONE"
