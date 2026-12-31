[identity]
schema_version = "2.0"
schema_type = "PRG"
prg_kind = "PLANE_PRG"
plane_id = "@P_handoff_gate"
plane_class = "DOMAIN"
parent_cka = "NONE"
law_rank = 50
state = "DRAFT"
human_audit = "PENDING"

[identity.cka_binding]
domain = "handoff"
aggregate = "gate"
action = "plane"

[plane_law_pack]
law_pack_version = "2.1"

[plane_law_pack.contract_syntax_profile]
core_non_derogation = true
prg_profile = "STANDARD"
rg_profile = "TS_STRICT"
trg_profile = "LINE_SPAN_12"

[plane_law_pack.contract_syntax_profile.rg_vocabulary]
allowed_roles = ["DOMAIN_CORE", "PORT", "ADAPTER"]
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
summary = "Pure deterministic cross-track join verifier and var/handoff store."

[plane_law_pack.dependency_law]
summary = "May bind @P_ssot via ssot_handoff_gate and read Line A / Line B via dedicated 1-to-1 connectors."

[plane_law_pack.capability_whitelist]
allowed_ambient_io = ["FILESYSTEM", "CLOCK_ENTROPY"]
allowed_external_packages = ["node:fs", "node:path", "node:crypto", "node:os", "node:url", "@material/material-color-utilities", "culori", "style-dictionary"]

[plane_law_pack.test_and_audit_law]
unit_test_command = "bun test test/p_handoff_gate/"
plane_local_only = true

[plane_law_pack.non_functional_law]
max_loc_per_file = 800
ascii_only = true
stdout_reserved_for_mcp = true

[[sites]]
role = "PORT"
impl_file = "handoff_gate_port.ts"
interface_file = "NONE"
rg_file = "proto/p_handoff_gate/handoff_gate_port/handoff_gate_port.rg"
trg_file = "proto/p_handoff_gate/handoff_gate_port/handoff_gate_port.trg"
topo_subdir = "NONE"
intent = "Closed signatures for cross-track join verifier and handoff store."

[sites.cka_binding]
domain = "handoff"
aggregate = "gate"
action = "port"

[[sites]]
role = "DOMAIN_CORE"
impl_file = "handoff_join_verify.ts"
interface_file = "NONE"
rg_file = "proto/p_handoff_gate/handoff_join_verify/handoff_join_verify.rg"
trg_file = "proto/p_handoff_gate/handoff_join_verify/handoff_join_verify.trg"
topo_subdir = "NONE"
intent = "Pure data-driven cross-track join verifier (zero hardcoded archetype ladders)."

[sites.cka_binding]
domain = "handoff"
aggregate = "join"
action = "verify"

[[sites]]
role = "ADAPTER"
impl_file = "handoff_store_io.ts"
interface_file = "NONE"
rg_file = "proto/p_handoff_gate/handoff_store_io/handoff_store_io.rg"
trg_file = "proto/p_handoff_gate/handoff_store_io/handoff_store_io.trg"
topo_subdir = "NONE"
intent = "Atomic var/handoff/ join record store and bundle reader with path-traversal guard."

[sites.cka_binding]
domain = "handoff"
aggregate = "store"
action = "io"

[[sites]]
role = "ADAPTER"
impl_file = "handoff_plane_compose.ts"
interface_file = "NONE"
rg_file = "proto/p_handoff_gate/handoff_plane_compose/handoff_plane_compose.rg"
trg_file = "proto/p_handoff_gate/handoff_plane_compose/handoff_plane_compose.trg"
topo_subdir = "NONE"
intent = "Public entrypoint facade for @P_handoff_gate."

[sites.cka_binding]
domain = "handoff"
aggregate = "plane"
action = "compose"

[[intra_plane_edges]]
edge_id = "edge_handoff_join_verify_to_handoff_gate_port"
edge_kind = "PORT"
from_cka = "handoff.join.verify"
to_cka = "handoff.gate.port"
intent = "handoff_join_verify uses handoff_gate_port"

[[intra_plane_edges]]
edge_id = "edge_handoff_store_io_to_handoff_gate_port"
edge_kind = "PORT"
from_cka = "handoff.store.io"
to_cka = "handoff.gate.port"
intent = "handoff_store_io uses handoff_gate_port"

[[intra_plane_edges]]
edge_id = "edge_handoff_plane_compose_to_handoff_gate_port"
edge_kind = "PORT"
from_cka = "handoff.plane.compose"
to_cka = "handoff.gate.port"
intent = "handoff_plane_compose uses handoff_gate_port"

[[intra_plane_edges]]
edge_id = "edge_handoff_plane_compose_to_handoff_join_verify"
edge_kind = "PORT"
from_cka = "handoff.plane.compose"
to_cka = "handoff.join.verify"
intent = "handoff_plane_compose wires handoff_join_verify"

[[intra_plane_edges]]
edge_id = "edge_handoff_plane_compose_to_handoff_store_io"
edge_kind = "PORT"
from_cka = "handoff.plane.compose"
to_cka = "handoff.store.io"
intent = "handoff_plane_compose wires handoff_store_io"
