[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "mcp_design_project.ts"
role = "PORT"
site_id = "mcp_design_project"
human_audit = "PENDING"

[identity.cka_binding]
domain = "mcp"
aggregate = "design"
action = "project"

[[allowed_imports]]
target = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_conn_mcp_design_core"
reason = "Inert design schema types."

[[interfaces]]
symbol = "projectGenerateTheme"
inputs = ["call: GenerateThemeCall"]
outputs = ["GenerateThemeCall"]
intent = "Pure projection for generateTheme."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "projectProposeLayout"
inputs = ["call: ProposeLayoutCall"]
outputs = ["ProposeLayoutCall"]
intent = "Pure projection for proposeLayout."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "projectCompileCss"
inputs = ["call: CompileCssCall"]
outputs = ["CompileCssCall"]
intent = "Pure projection for compileCss."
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
