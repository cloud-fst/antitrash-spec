[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "design_core_port.ts"
role = "PORT"
site_id = "design_core_port"
human_audit = "PENDING"

[identity.cka_binding]
domain = "design"
aggregate = "core"
action = "port"

[[allowed_imports]]
target = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_design_core"
reason = "Inert SSOT reference via ssot_design_core."

[[interfaces]]
symbol = "CssCompileRequest"
inputs = []
outputs = ["CssCompileRequest"]
intent = "Inputs for Style Dictionary subprocess compilation."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "CssCompileOutput"
inputs = []
outputs = ["CssCompileOutput"]
intent = "Compiled CSS bundle manifest and file outputs."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "DesignStore"
inputs = []
outputs = ["DesignStore"]
intent = "Closed filesystem store contract for themes, layouts, css manifests, and kits."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "DesignCoreFacade"
inputs = []
outputs = ["DesignCoreFacade"]
intent = "Closed public operations exposed by @P_design_core."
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
