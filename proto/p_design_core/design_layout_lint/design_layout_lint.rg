[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "design_layout_lint.ts"
role = "DOMAIN_CORE"
site_id = "design_layout_lint"
human_audit = "PENDING"

[identity.cka_binding]
domain = "design"
aggregate = "layout"
action = "lint"

[[allowed_imports]]
target = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_design_core"
reason = "Inert SSOT reference via ssot_design_core."

[[allowed_imports]]
target = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_design_core"
reason = "Inert SSOT reference via ssot_design_core."

[[interfaces]]
symbol = "proposeLayoutGrid"
inputs = ["spec: LivingSpec", "archetype: LayoutArchetype"]
outputs = ["LayoutGridSpec"]
intent = "Deterministically propose an Open Props compliant LayoutGridSpec aligned 1:1 with LivingSpec zones."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "lintLayoutGrid"
inputs = ["grid: LayoutGridSpec", "spec: LivingSpec"]
outputs = ["LayoutLintResult"]
intent = "Deterministically lint spacing steps, reading width, elevation range, and 1:1 zone alignment."
requires = []
ensures = []
invariant = []

[algorithm]
strategy = "LINEAR_SCAN"
time_complexity = "O(n)"
space_complexity = "O(n)"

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
