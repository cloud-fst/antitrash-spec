[identity]
schema_version = "2.0"
schema_type = "PRG"
prg_kind = "PLANE_PRG"
plane_id = "@P_design_core"
plane_class = "DOMAIN"
parent_cka = "NONE"
law_rank = 50
state = "DRAFT"
human_audit = "PENDING"

[identity.cka_binding]
domain = "design"
aggregate = "core"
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
summary = "Deterministic visual algebra, Open Props layout lint, Style Dictionary CSS compile, and var/design store."

[plane_law_pack.dependency_law]
summary = "May bind @P_ssot via ssot_design_core and call @P_spec_core exclusively via @P_conn_design_core_spec_core."

[plane_law_pack.capability_whitelist]
allowed_ambient_io = ["FILESYSTEM", "HOST_RUNTIME_STATE", "CLOCK_ENTROPY"]
allowed_external_packages = ["node:fs", "node:path", "node:crypto", "node:os", "node:url", "@material/material-color-utilities", "culori", "style-dictionary"]

[plane_law_pack.test_and_audit_law]
unit_test_command = "bun test test/p_design_core/"
plane_local_only = true

[plane_law_pack.non_functional_law]
max_loc_per_file = 800
ascii_only = true
stdout_reserved_for_mcp = true

[[sites]]
role = "PORT"
impl_file = "design_core_port.ts"
interface_file = "NONE"
rg_file = "proto/p_design_core/design_core_port/design_core_port.rg"
trg_file = "proto/p_design_core/design_core_port/design_core_port.trg"
topo_subdir = "NONE"
intent = "Closed DTO signatures for theme algebra, layout lint, CSS compile, and design store."

[sites.cka_binding]
domain = "design"
aggregate = "core"
action = "port"

[[sites]]
role = "DOMAIN_CORE"
impl_file = "design_theme_algebra.ts"
interface_file = "NONE"
rg_file = "proto/p_design_core/design_theme_algebra/design_theme_algebra.rg"
trg_file = "proto/p_design_core/design_theme_algebra/design_theme_algebra.trg"
topo_subdir = "NONE"
intent = "Pure deterministic HCT palette + Culori WCAG AA contrast solver."

[sites.cka_binding]
domain = "design"
aggregate = "theme"
action = "algebra"

[[sites]]
role = "DOMAIN_CORE"
impl_file = "design_layout_lint.ts"
interface_file = "NONE"
rg_file = "proto/p_design_core/design_layout_lint/design_layout_lint.rg"
trg_file = "proto/p_design_core/design_layout_lint/design_layout_lint.trg"
topo_subdir = "NONE"
intent = "Pure Open Props spacing, reading width, elevation, and zone-alignment proposal and linter."

[sites.cka_binding]
domain = "design"
aggregate = "layout"
action = "lint"

[[sites]]
role = "ADAPTER"
impl_file = "design_css_worker.ts"
interface_file = "NONE"
rg_file = "proto/p_design_core/design_css_worker/design_css_worker.rg"
trg_file = "proto/p_design_core/design_css_worker/design_css_worker.trg"
topo_subdir = "NONE"
intent = "Isolated Style Dictionary worker invoked inside a Bun subprocess."

[sites.cka_binding]
domain = "design"
aggregate = "css"
action = "worker"

[[sites]]
role = "ADAPTER"
impl_file = "design_css_compile.ts"
interface_file = "NONE"
rg_file = "proto/p_design_core/design_css_compile/design_css_compile.rg"
trg_file = "proto/p_design_core/design_css_compile/design_css_compile.trg"
topo_subdir = "NONE"
intent = "Subprocess-isolated Style Dictionary compiler with 15s SIGKILL timeout and post-lint."

[sites.cka_binding]
domain = "design"
aggregate = "css"
action = "compile"

[[sites]]
role = "ADAPTER"
impl_file = "design_store_io.ts"
interface_file = "NONE"
rg_file = "proto/p_design_core/design_store_io/design_store_io.rg"
trg_file = "proto/p_design_core/design_store_io/design_store_io.trg"
topo_subdir = "NONE"
intent = "Atomic var/design/ store with strict path-traversal guard."

[sites.cka_binding]
domain = "design"
aggregate = "store"
action = "io"

[[sites]]
role = "ADAPTER"
impl_file = "design_plane_compose.ts"
interface_file = "NONE"
rg_file = "proto/p_design_core/design_plane_compose/design_plane_compose.rg"
trg_file = "proto/p_design_core/design_plane_compose/design_plane_compose.trg"
topo_subdir = "NONE"
intent = "Public entrypoint facade for @P_design_core."

[sites.cka_binding]
domain = "design"
aggregate = "plane"
action = "compose"

[[intra_plane_edges]]
edge_id = "edge_design_theme_algebra_to_design_core_port"
edge_kind = "PORT"
from_cka = "design.theme.algebra"
to_cka = "design.core.port"
intent = "design_theme_algebra uses design_core_port"

[[intra_plane_edges]]
edge_id = "edge_design_layout_lint_to_design_core_port"
edge_kind = "PORT"
from_cka = "design.layout.lint"
to_cka = "design.core.port"
intent = "design_layout_lint uses design_core_port"

[[intra_plane_edges]]
edge_id = "edge_design_css_compile_to_design_core_port"
edge_kind = "PORT"
from_cka = "design.css.compile"
to_cka = "design.core.port"
intent = "design_css_compile uses design_core_port"

[[intra_plane_edges]]
edge_id = "edge_design_store_io_to_design_core_port"
edge_kind = "PORT"
from_cka = "design.store.io"
to_cka = "design.core.port"
intent = "design_store_io uses design_core_port"

[[intra_plane_edges]]
edge_id = "edge_design_plane_compose_to_design_core_port"
edge_kind = "PORT"
from_cka = "design.plane.compose"
to_cka = "design.core.port"
intent = "design_plane_compose uses design_core_port"

[[intra_plane_edges]]
edge_id = "edge_design_plane_compose_to_design_theme_algebra"
edge_kind = "PORT"
from_cka = "design.plane.compose"
to_cka = "design.theme.algebra"
intent = "design_plane_compose wires design_theme_algebra"

[[intra_plane_edges]]
edge_id = "edge_design_plane_compose_to_design_layout_lint"
edge_kind = "PORT"
from_cka = "design.plane.compose"
to_cka = "design.layout.lint"
intent = "design_plane_compose wires design_layout_lint"

[[intra_plane_edges]]
edge_id = "edge_design_plane_compose_to_design_css_compile"
edge_kind = "PORT"
from_cka = "design.plane.compose"
to_cka = "design.css.compile"
intent = "design_plane_compose wires design_css_compile"

[[intra_plane_edges]]
edge_id = "edge_design_plane_compose_to_design_store_io"
edge_kind = "PORT"
from_cka = "design.plane.compose"
to_cka = "design.store.io"
intent = "design_plane_compose wires design_store_io"
