[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "mcp_design_forward.ts"
role = "DOMAIN_CORE"
site_id = "mcp_design_forward"
human_audit = "PENDING"

[identity.cka_binding]
domain = "mcp"
aggregate = "design"
action = "forward"

[[allowed_imports]]
target = "impl/p_design_core/design_plane_compose/design_plane_compose.ts"
source_kind = "CROSS_PLANE_CONNECTOR"
bond_id = "@P_conn_mcp_entry_design_core"
reason = "Connector forward to target Domain Plane via @P_conn_mcp_entry_design_core."

[[allowed_imports]]
target = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_conn_mcp_design_core"
reason = "Inert SSOT reference via ssot_conn_mcp_design_core."

[[allowed_imports]]
target = "impl/connectors/p_conn_mcp_entry_design_core/mcp_design_project/mcp_design_project.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_mcp_design_forward_to_mcp_design_project"
reason = "Intra-plane PORT edge edge_mcp_design_forward_to_mcp_design_project."

[[interfaces]]
symbol = "forwardGenerateTheme"
inputs = ["call: GenerateThemeCall"]
outputs = ["GenerateThemeResult"]
intent = "Forward generateTheme to @P_design_core."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "forwardProposeLayout"
inputs = ["call: ProposeLayoutCall"]
outputs = ["ProposeLayoutResult"]
intent = "Forward proposeLayout to @P_design_core."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "forwardCompileCss"
inputs = ["call: CompileCssCall"]
outputs = ["Promise<CompileCssResult>"]
intent = "Forward compileCss to @P_design_core."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "forwardReadTheme"
inputs = ["designDir: string", "themeId: string"]
outputs = ["ThemeReadResult"]
intent = "Forward readTheme to @P_design_core."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "forwardReadLayout"
inputs = ["designDir: string", "pageId: string"]
outputs = ["LayoutReadResult"]
intent = "Forward readLayout to @P_design_core."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "forwardReadCss"
inputs = ["designDir: string", "themeId: string"]
outputs = ["CssReadResult"]
intent = "Forward readCss to @P_design_core."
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
