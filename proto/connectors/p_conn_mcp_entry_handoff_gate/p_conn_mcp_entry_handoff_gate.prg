[identity]
schema_version = "2.0"
schema_type = "PRG"
prg_kind = "PLANE_PRG"
plane_id = "@P_conn_mcp_entry_handoff_gate"
plane_class = "CONNECTOR"
parent_cka = "NONE"
law_rank = 50
state = "DRAFT"
human_audit = "PENDING"

[identity.cka_binding]
domain = "conn"
aggregate = "mcp"
action = "handoff"

[plane_law_pack]
law_pack_version = "2.1"

[plane_law_pack.contract_syntax_profile]
core_non_derogation = true
prg_profile = "STANDARD"
rg_profile = "TS_STRICT"
trg_profile = "LINE_SPAN_12"

[plane_law_pack.contract_syntax_profile.rg_vocabulary]
allowed_roles = ["DOMAIN_CORE", "PORT"]
allowed_mutation = ["PURE", "OUT_PARAM_ONLY", "LOCAL_EPHEMERAL", "OWNED_STATE_MUTATION"]
allowed_global_state = ["FORBIDDEN", "READ_ONLY_CONST", "SCOPED_SINGLETON_EXPLICIT"]
allowed_memory_policy = ["NONE", "STACK_ONLY", "HEAP_ALLOWED", "ARENA_ONLY", "PREALLOC_BUFFER"]
allowed_ownership_model = ["SHARED_IMMUTABLE", "VALUE_COPY", "BORROWED_REF", "OWNED_MOVE"]
allowed_failure_modes = ["NOEXCEPT_TOTAL", "RETURN_STATUS", "THROW_TYPED_ERROR", "ABORT_ON_INVARIANT"]

[plane_law_pack.contract_syntax_profile.trg_vocabulary]
edge_keys = [
  "edge_id", "caller_symbol", "caller_file", "caller_line",
  "callee_symbol", "callee_site", "bond_id", "resolution",
  "mechanism", "target_file", "target_start_line", "target_end_line"
]

[plane_law_pack.naming_law]
site_stem_pattern = "^[a-z0-9]+_[a-z0-9]+_[a-z0-9]+$"
impl_file_suffix = ".ts"
identifier_style = "camelCase_and_PascalCase_ASCII_only"
host_manifests = []
atomic_asset_roots = []

[plane_law_pack.boundary_law]
summary = "Stateless pure 1-to-1 connector @P_conn_mcp_entry_handoff_gate."

[plane_law_pack.dependency_law]
summary = "Binds @P_ssot via ssot_conn_mcp_handoff_gate and forwards solely to target Domain Plane compose."

[plane_law_pack.capability_whitelist]
allowed_ambient_io = []
allowed_external_packages = ["node:fs", "node:path", "node:crypto", "node:os", "node:url", "@material/material-color-utilities", "culori", "style-dictionary"]

[plane_law_pack.test_and_audit_law]
unit_test_command = "bun test test/connectors/p_conn_mcp_entry_handoff_gate/"
plane_local_only = true

[plane_law_pack.non_functional_law]
max_loc_per_file = 800
ascii_only = true
stdout_reserved_for_mcp = true

[[sites]]
role = "PORT"
impl_file = "mcp_handoff_project.ts"
interface_file = "NONE"
rg_file = "proto/connectors/p_conn_mcp_entry_handoff_gate/mcp_handoff_project/mcp_handoff_project.rg"
trg_file = "proto/connectors/p_conn_mcp_entry_handoff_gate/mcp_handoff_project/mcp_handoff_project.trg"
topo_subdir = "NONE"
intent = "Pure inert schema projection for @P_conn_mcp_entry_handoff_gate."

[sites.cka_binding]
domain = "mcp"
aggregate = "handoff"
action = "project"

[[sites]]
role = "DOMAIN_CORE"
impl_file = "mcp_handoff_forward.ts"
interface_file = "NONE"
rg_file = "proto/connectors/p_conn_mcp_entry_handoff_gate/mcp_handoff_forward/mcp_handoff_forward.rg"
trg_file = "proto/connectors/p_conn_mcp_entry_handoff_gate/mcp_handoff_forward/mcp_handoff_forward.trg"
topo_subdir = "NONE"
intent = "Stateless effect-polymorphic forwarder for @P_conn_mcp_entry_handoff_gate."

[sites.cka_binding]
domain = "mcp"
aggregate = "handoff"
action = "forward"

[[intra_plane_edges]]
edge_id = "edge_mcp_handoff_forward_to_mcp_handoff_project"
edge_kind = "PORT"
from_cka = "mcp.handoff.forward"
to_cka = "mcp.handoff.project"
intent = "mcp_handoff_forward uses mcp_handoff_project"
