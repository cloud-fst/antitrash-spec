[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "design_plane_compose.ts"
role = "ADAPTER"
site_id = "design_plane_compose"
human_audit = "PENDING"

[identity.cka_binding]
domain = "design"
aggregate = "plane"
action = "compose"

[[allowed_imports]]
target = "impl/connectors/p_conn_design_core_spec_core/design_core_forward/design_core_forward.ts"
source_kind = "CROSS_PLANE_CONNECTOR"
bond_id = "@P_conn_design_core_spec_core"
reason = "Cross-plane call via @P_conn_design_core_spec_core."

[[allowed_imports]]
target = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_design_core"
reason = "Inert SSOT reference via ssot_design_core."

[[allowed_imports]]
target = "impl/p_design_core/design_css_compile/design_css_compile.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_design_plane_compose_to_design_css_compile"
reason = "Intra-plane PORT edge edge_design_plane_compose_to_design_css_compile."

[[allowed_imports]]
target = "impl/p_design_core/design_layout_lint/design_layout_lint.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_design_plane_compose_to_design_layout_lint"
reason = "Intra-plane PORT edge edge_design_plane_compose_to_design_layout_lint."

[[allowed_imports]]
target = "impl/p_design_core/design_store_io/design_store_io.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_design_plane_compose_to_design_store_io"
reason = "Intra-plane PORT edge edge_design_plane_compose_to_design_store_io."

[[allowed_imports]]
target = "impl/p_design_core/design_theme_algebra/design_theme_algebra.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_design_plane_compose_to_design_theme_algebra"
reason = "Intra-plane PORT edge edge_design_plane_compose_to_design_theme_algebra."

[[interfaces]]
symbol = "generateTheme"
inputs = ["call: GenerateThemeCall"]
outputs = ["GenerateThemeResult"]
intent = "Generate and persist light+dark WCAG AA theme pair."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "proposeLayout"
inputs = ["call: ProposeLayoutCall"]
outputs = ["ProposeLayoutResult"]
intent = "Propose, lint, and persist Open Props LayoutGridSpec for a committed LivingSpec."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "compileCss"
inputs = ["call: CompileCssCall"]
outputs = ["Promise<CompileCssResult>"]
intent = "Compile and persist Style Dictionary CSS bundle for a stored theme and optional layout."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "readTheme"
inputs = ["designDir: string", "themeId: string"]
outputs = ["ThemeReadResult"]
intent = "Read stored theme pair by theme_id."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "readLayout"
inputs = ["designDir: string", "pageId: string"]
outputs = ["LayoutReadResult"]
intent = "Read stored layout grid by page_id."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "readCss"
inputs = ["designDir: string", "themeId: string"]
outputs = ["CssReadResult"]
intent = "Read stored CSS bundle manifest by theme_id."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "readKit"
inputs = ["designDir: string", "kitVersion: string"]
outputs = ["KitReadResult"]
intent = "Read stored MaterialKitSpec by kit_version (returns KIT_NOT_FOUND when absent)."
requires = []
ensures = []
invariant = []

[algorithm]
strategy = "STRAIGHT_LINE_PROJECTION"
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
mode = "RETURN_STATUS"
error_domain = "DesignFailure"
