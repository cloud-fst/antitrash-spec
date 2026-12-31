[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "design_theme_algebra.ts"
role = "DOMAIN_CORE"
site_id = "design_theme_algebra"
human_audit = "PENDING"

[identity.cka_binding]
domain = "design"
aggregate = "theme"
action = "algebra"

[[allowed_imports]]
target = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_design_core"
reason = "Inert SSOT reference via ssot_design_core."

[[allowed_imports]]
target = "@material/material-color-utilities"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "External package @material/material-color-utilities."

[[allowed_imports]]
target = "culori"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "External package culori."

[[interfaces]]
symbol = "DesignThemeError"
inputs = []
outputs = ["DesignThemeError"]
intent = "Fail-loud error when hex seed is invalid or WCAG AA fails to converge."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "generateThemePair"
inputs = ["seedHex: string", "themeId: string", "brandName: string"]
outputs = ["ThemePairRecord"]
intent = "Deterministically derive WCAG AA compliant light and dark ThemeTokenSpec pair."
requires = []
ensures = []
invariant = []

[algorithm]
strategy = "BOUNDED_ITERATION"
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
mode = "THROW_TYPED_ERROR"
error_domain = "DesignThemeError"
