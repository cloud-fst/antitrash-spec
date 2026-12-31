[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "mcp_core_project.ts"
role = "PORT"
site_id = "mcp_core_project"
human_audit = "PENDING"

[identity.cka_binding]
domain = "mcp"
aggregate = "core"
action = "project"

[[allowed_imports]]
target = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_conn_mcp_spec_core"
reason = "Read-only inert declarations from ssot_mcp_contract."

[[allowed_imports]]
target = "impl/p_ssot/ssot_rule_catalog/ssot_rule_catalog.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_conn_mcp_spec_core"
reason = "Read-only inert declarations from ssot_rule_catalog."

[[interfaces]]
symbol = "ValidateSpecCall"
inputs = []
outputs = ["ValidateSpecCall"]
intent = "Forward eSpecCall to @P_spec_core."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "ValidateSpecReply"
inputs = []
outputs = ["ValidateSpecReply"]
intent = "Forward eSpecReply to @P_spec_core."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "GetAxiomCatalogCall"
inputs = []
outputs = ["GetAxiomCatalogCall"]
intent = "Forward mCatalogCall to @P_spec_core."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "GetAxiomCatalogReply"
inputs = []
outputs = ["GetAxiomCatalogReply"]
intent = "Forward mCatalogReply to @P_spec_core."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "GetPageCall"
inputs = []
outputs = ["GetPageCall"]
intent = "Forward Call to @P_spec_core."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "GetPageReply"
inputs = []
outputs = ["GetPageReply"]
intent = "Forward Reply to @P_spec_core."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "GetPageListCall"
inputs = []
outputs = ["GetPageListCall"]
intent = "Forward ListCall to @P_spec_core."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "GetPageListReply"
inputs = []
outputs = ["GetPageListReply"]
intent = "Forward ListReply to @P_spec_core."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "RenderWireframeCall"
inputs = []
outputs = ["RenderWireframeCall"]
intent = "Forward ireframeCall to @P_spec_core."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "RenderWireframeReply"
inputs = []
outputs = ["RenderWireframeReply"]
intent = "Forward ireframeReply to @P_spec_core."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "CommitVersionCall"
inputs = []
outputs = ["CommitVersionCall"]
intent = "Forward ersionCall to @P_spec_core."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "CommitVersionReply"
inputs = []
outputs = ["CommitVersionReply"]
intent = "Forward ersionReply to @P_spec_core."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "WireCall"
inputs = []
outputs = ["WireCall"]
intent = "Inert declaration WireCall."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "WireReply"
inputs = []
outputs = ["WireReply"]
intent = "Forward ly to @P_spec_core."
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
