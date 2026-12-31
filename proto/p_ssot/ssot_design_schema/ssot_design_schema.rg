[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "ssot_design_schema.ts"
role = "PORT"
site_id = "ssot_design_schema"
human_audit = "PENDING"

[identity.cka_binding]
domain = "ssot"
aggregate = "design"
action = "schema"

[[allowed_imports]]
target = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
source_kind = "LOCAL_SITE"
bond_id = "NONE"
reason = "No cross-site import."

[[interfaces]]
symbol = "SPACING_STEPS"
inputs = []
outputs = ["SPACING_STEPS"]
intent = "Closed Open Props 4px/8px spacing step ladder."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "SpacingStep"
inputs = []
outputs = ["SpacingStep"]
intent = "Union over SPACING_STEPS."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "LAYOUT_ARCHETYPES"
inputs = []
outputs = ["LAYOUT_ARCHETYPES"]
intent = "Closed Phase I layout archetype identifiers."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "LayoutArchetype"
inputs = []
outputs = ["LayoutArchetype"]
intent = "Union over LAYOUT_ARCHETYPES."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "THEME_MODES"
inputs = []
outputs = ["THEME_MODES"]
intent = "Closed light/dark theme modes."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "ThemeMode"
inputs = []
outputs = ["ThemeMode"]
intent = "Union over THEME_MODES."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "ThemeSemanticRoles"
inputs = []
outputs = ["ThemeSemanticRoles"]
intent = "Semantic color role mapping computed by HCT."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "ThemeContrastAudit"
inputs = []
outputs = ["ThemeContrastAudit"]
intent = "WCAG AA contrast proof record."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "ThemeTokenSpec"
inputs = []
outputs = ["ThemeTokenSpec"]
intent = "Color algebra and contrast proof contract."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "ThemePairRecord"
inputs = []
outputs = ["ThemePairRecord"]
intent = "Stored light and dark ThemeTokenSpec pair for one theme_id."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "ZoneGeometry"
inputs = []
outputs = ["ZoneGeometry"]
intent = "Per-zone spacing, width, and elevation geometry."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "LayoutGridSpec"
inputs = []
outputs = ["LayoutGridSpec"]
intent = "Spatial grid and visual rhythm contract."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "LayoutViolation"
inputs = []
outputs = ["LayoutViolation"]
intent = "Deterministic Grid Linter violation entry."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "LayoutLintResult"
inputs = []
outputs = ["LayoutLintResult"]
intent = "Pass or fail verdict of the Grid Linter."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "CssFileEntry"
inputs = []
outputs = ["CssFileEntry"]
intent = "Compiled CSS file path and SHA-256 digest."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "CssBundleManifestSpec"
inputs = []
outputs = ["CssBundleManifestSpec"]
intent = "Compiled CSS manifest and lint audit contract."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "MaterialComponentSpec"
inputs = []
outputs = ["MaterialComponentSpec"]
intent = "Single component entry inside MaterialKitSpec."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "MaterialKitSpec"
inputs = []
outputs = ["MaterialKitSpec"]
intent = "Shared component kit and physical witness contract."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "GenerateThemeCall"
inputs = []
outputs = ["GenerateThemeCall"]
intent = "Input payload for design_generate_theme."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "ProposeLayoutCall"
inputs = []
outputs = ["ProposeLayoutCall"]
intent = "Input payload for design_propose_layout."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "CompileCssCall"
inputs = []
outputs = ["CompileCssCall"]
intent = "Input payload for design_compile_css."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "DesignFailure"
inputs = []
outputs = ["DesignFailure"]
intent = "Typed failure envelope for @P_design_core."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "GenerateThemeResult"
inputs = []
outputs = ["GenerateThemeResult"]
intent = "Result union for design_generate_theme."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "ProposeLayoutResult"
inputs = []
outputs = ["ProposeLayoutResult"]
intent = "Result union for design_propose_layout."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "CompileCssResult"
inputs = []
outputs = ["CompileCssResult"]
intent = "Result union for design_compile_css."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "ThemeReadResult"
inputs = []
outputs = ["ThemeReadResult"]
intent = "Result union for reading a stored theme."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "LayoutReadResult"
inputs = []
outputs = ["LayoutReadResult"]
intent = "Result union for reading a stored layout."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "CssReadResult"
inputs = []
outputs = ["CssReadResult"]
intent = "Result union for reading a stored CSS manifest."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "KitReadResult"
inputs = []
outputs = ["KitReadResult"]
intent = "Result union for reading a stored MaterialKitSpec."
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
banned_ast = ["SHARED_MUTABLE_GLOBAL", "STATIC_MUTABLE_STORAGE", "BEHAVIORAL_FUNCTION_BODY", "SINGLETON_REGISTRY", "AMBIENT_IO_CALL"]

[failure_mode]
mode = "NOEXCEPT_TOTAL"
error_domain = "NONE"
