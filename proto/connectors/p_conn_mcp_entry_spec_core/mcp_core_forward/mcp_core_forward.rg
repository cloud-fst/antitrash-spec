[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "mcp_core_forward.ts"
role = "DOMAIN_CORE"
site_id = "mcp_core_forward"
human_audit = "PENDING"

[identity.cka_binding]
domain = "mcp"
aggregate = "core"
action = "forward"

[[allowed_imports]]
target = "impl/p_spec_core/spec_plane_compose/spec_plane_compose.ts"
source_kind = "CROSS_PLANE_CONNECTOR"
bond_id = "@P_conn_mcp_entry_spec_core"
reason = "Cross-plane call through @P_conn_mcp_entry_spec_core to spec_plane_compose."

[[allowed_imports]]
target = "impl/connectors/p_conn_mcp_entry_spec_core/mcp_core_project/mcp_core_project.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_mcp_core_forward_to_mcp_core_project"
reason = "Intra-plane use of mcp_core_project."

[[interfaces]]
symbol = "forwardValidateSpec"
inputs = ["call: ValidateSpecCall"]
outputs = ["ValidateSpecReply"]
intent = "Forward ValidateSpec to @P_spec_core."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "forwardGetAxiomCatalog"
inputs = []
outputs = ["GetAxiomCatalogReply"]
intent = "Forward GetAxiomCatalog to @P_spec_core."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "forwardGetPage"
inputs = ["call: GetPageCall"]
outputs = ["GetPageReply"]
intent = "Forward GetPage to @P_spec_core."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "forwardGetPageList"
inputs = ["call: GetPageListCall"]
outputs = ["GetPageListReply"]
intent = "Forward GetPageList to @P_spec_core."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "forwardRenderWireframe"
inputs = ["call: RenderWireframeCall"]
outputs = ["RenderWireframeReply"]
intent = "Forward RenderWireframe to @P_spec_core."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "forwardCommitVersion"
inputs = ["call: CommitVersionCall"]
outputs = ["CommitVersionReply"]
intent = "Forward CommitVersion to @P_spec_core."
requires = []
ensures = []
invariant = []

[algorithm]
strategy = "DELEGATE_FORWARD"
time_complexity = "O(1)"
space_complexity = "O(1)"

[memory_and_effects]
memory_policy = "NONE"
ownership_model = "VALUE_COPY"
global_state = "FORBIDDEN"
mutation = "PURE"
ambient_io = []
banned_ast = ["SHARED_MUTABLE_GLOBAL", "AMBIENT_IO_CALL", "STDOUT_WRITE"]

[failure_mode]
mode = "NOEXCEPT_TOTAL"
error_domain = "NONE"
