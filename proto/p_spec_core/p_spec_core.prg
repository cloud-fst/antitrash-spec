[identity]
schema_version = "2.0"
schema_type = "PRG"
prg_kind = "PLANE_PRG"
plane_class = "DOMAIN"
law_rank = 10
plane_id = "@P_spec_core"
state = "DRAFT"
human_audit = "PENDING"
parent_cka = "NONE"

[identity.cka_binding]
domain = "spec"
aggregate = "core"
action = "plane"

[layout]
proto_dir = "proto/p_spec_core"
impl_dir = "impl/p_spec_core"
test_dir = "test/p_spec_core"

[contract_syntax_profile]
core_non_derogation = true

[contract_syntax_profile.prg_profile]
node_kind = "PLANE_PRG"
architectural_pattern = "ports_and_adapters"
allowed_roles = ["DOMAIN_CORE", "PORT", "ADAPTER"]

[contract_syntax_profile.rg_profile.predicates]
hoare_mode = "OPTIONAL"
algorithm_bounds = "REQUIRED"
banned_ast_policy = "REQUIRED"

[contract_syntax_profile.rg_profile.rg_vocabulary.extensions]
strategy_tokens = []
banned_ast_categories = ["STDOUT_WRITE"]
memory_policy_tokens = []
ownership_model_tokens = []
failure_mode_subset = []

[contract_syntax_profile.rg_profile.rg_vocabulary.host_ast_map]
STDOUT_WRITE = ["console.log", "console.info", "console.debug", "process.stdout.write"]
SHARED_MUTABLE_GLOBAL = ["module-level let", "module-level var"]

[contract_syntax_profile.trg_profile.trg_vocabulary.extensions]
mechanism_tokens = ["type_reference"]
bond_id_tokens = []
callee_site_tokens = []

[contract_syntax_profile.trg_profile.trg_vocabulary.column_map]

[naming_law]
impl_leaf_pattern = "<stem>.ts"
export_spelling = "camelCase | PascalCase | UPPER_SNAKE_CASE"
host_manifests = ["impl/p_spec_core/spec_store_read/admin_shell_d12.spec.json"]
atomic_asset_roots = []

[ast_binding]
port_dto_check = "STRICT"
host_rules = ["PORT sites export type aliases only", "Inert DTOs use readonly fields"]

[capability_whitelist]
allowed_ambient_io = ["FILESYSTEM"]

[domain_invariants]
rules = ["Judge output is deterministic and offline", "No dependency on @P_llm_gateway", "IAM-only predicates live in spec_pack_iam", "No console output on stdout"]

[test_projection]
draft_test_rw = true
acceptance_gate = "OPTIONAL"
notes = ["bun test runs plane-local <stem>.test.ts mirrors"]

[draft_fill_notes]
notes = ["Composition adapter wires DOMAIN_CORE collaborators so that Sec. 1.1.1(2) holds"]

[[sites]]
role = "PORT"
impl_file = "spec_schema_bind.ts"
interface_file = "NONE"
rg_file = "proto/p_spec_core/spec_schema_bind/spec_schema_bind.rg"
trg_file = "proto/p_spec_core/spec_schema_bind/spec_schema_bind.trg"
topo_subdir = "NONE"
intent = "Closed Living Spec schema port and judge signature."

[sites.cka_binding]
domain = "spec"
aggregate = "schema"
action = "bind"

[[sites]]
role = "PORT"
impl_file = "spec_pack_port.ts"
interface_file = "NONE"
rg_file = "proto/p_spec_core/spec_pack_port/spec_pack_port.rg"
trg_file = "proto/p_spec_core/spec_pack_port/spec_pack_port.trg"
topo_subdir = "NONE"
intent = "Domain rule pack port and registry shape."

[sites.cka_binding]
domain = "spec"
aggregate = "pack"
action = "port"

[[sites]]
role = "DOMAIN_CORE"
impl_file = "spec_axiom_validate.ts"
interface_file = "NONE"
rg_file = "proto/p_spec_core/spec_axiom_validate/spec_axiom_validate.rg"
trg_file = "proto/p_spec_core/spec_axiom_validate/spec_axiom_validate.trg"
topo_subdir = "NONE"
intent = "Zod schema gate and core axiom judge that dispatches requested domain packs."

[sites.cka_binding]
domain = "spec"
aggregate = "axiom"
action = "validate"

[[sites]]
role = "DOMAIN_CORE"
impl_file = "spec_pack_iam.ts"
interface_file = "NONE"
rg_file = "proto/p_spec_core/spec_pack_iam/spec_pack_iam.rg"
trg_file = "proto/p_spec_core/spec_pack_iam/spec_pack_iam.trg"
topo_subdir = "NONE"
intent = "iam_authz domain rule pack."

[sites.cka_binding]
domain = "spec"
aggregate = "pack"
action = "iam"

[[sites]]
role = "DOMAIN_CORE"
impl_file = "spec_diff_compute.ts"
interface_file = "NONE"
rg_file = "proto/p_spec_core/spec_diff_compute/spec_diff_compute.rg"
trg_file = "proto/p_spec_core/spec_diff_compute/spec_diff_compute.trg"
topo_subdir = "NONE"
intent = "Structural diff between two Living Specs."

[sites.cka_binding]
domain = "spec"
aggregate = "diff"
action = "compute"

[[sites]]
role = "DOMAIN_CORE"
impl_file = "spec_wireframe_compile.ts"
interface_file = "NONE"
rg_file = "proto/p_spec_core/spec_wireframe_compile/spec_wireframe_compile.rg"
trg_file = "proto/p_spec_core/spec_wireframe_compile/spec_wireframe_compile.trg"
topo_subdir = "NONE"
intent = "Deterministic grayscale wireframe HTML compiler."

[sites.cka_binding]
domain = "spec"
aggregate = "wireframe"
action = "compile"

[[sites]]
role = "ADAPTER"
impl_file = "spec_store_read.ts"
interface_file = "NONE"
rg_file = "proto/p_spec_core/spec_store_read/spec_store_read.rg"
trg_file = "proto/p_spec_core/spec_store_read/spec_store_read.trg"
topo_subdir = "NONE"
intent = "Read committed specs, candidates, and the built-in D1.2 fixture."

[sites.cka_binding]
domain = "spec"
aggregate = "store"
action = "read"

[[sites]]
role = "ADAPTER"
impl_file = "spec_store_write.ts"
interface_file = "NONE"
rg_file = "proto/p_spec_core/spec_store_write/spec_store_write.rg"
trg_file = "proto/p_spec_core/spec_store_write/spec_store_write.trg"
topo_subdir = "NONE"
intent = "Write candidates, committed versions, and immutable handoff diffs."

[sites.cka_binding]
domain = "spec"
aggregate = "store"
action = "write"

[[sites]]
role = "ADAPTER"
impl_file = "spec_plane_compose.ts"
interface_file = "NONE"
rg_file = "proto/p_spec_core/spec_plane_compose/spec_plane_compose.rg"
trg_file = "proto/p_spec_core/spec_plane_compose/spec_plane_compose.trg"
topo_subdir = "NONE"
intent = "Composition root that binds the pack registry and exposes the plane entry."

[sites.cka_binding]
domain = "spec"
aggregate = "plane"
action = "compose"

[[intra_plane_edges]]
edge_id = "edge_spec_axiom_validate_to_spec_pack_port"
edge_kind = "PORT"
from_cka = "spec.axiom.validate"
to_cka = "spec.pack.port"
intent = "spec_axiom_validate uses spec_pack_port"

[[intra_plane_edges]]
edge_id = "edge_spec_axiom_validate_to_spec_schema_bind"
edge_kind = "PORT"
from_cka = "spec.axiom.validate"
to_cka = "spec.schema.bind"
intent = "spec_axiom_validate uses spec_schema_bind"

[[intra_plane_edges]]
edge_id = "edge_spec_pack_iam_to_spec_pack_port"
edge_kind = "PORT"
from_cka = "spec.pack.iam"
to_cka = "spec.pack.port"
intent = "spec_pack_iam uses spec_pack_port"

[[intra_plane_edges]]
edge_id = "edge_spec_store_read_to_spec_schema_bind"
edge_kind = "PORT"
from_cka = "spec.store.read"
to_cka = "spec.schema.bind"
intent = "spec_store_read uses spec_schema_bind"

[[intra_plane_edges]]
edge_id = "edge_spec_store_write_to_spec_schema_bind"
edge_kind = "PORT"
from_cka = "spec.store.write"
to_cka = "spec.schema.bind"
intent = "spec_store_write uses spec_schema_bind"

[[intra_plane_edges]]
edge_id = "edge_spec_store_write_to_spec_store_read"
edge_kind = "PORT"
from_cka = "spec.store.write"
to_cka = "spec.store.read"
intent = "spec_store_write uses spec_store_read"

[[intra_plane_edges]]
edge_id = "edge_spec_plane_compose_to_spec_axiom_validate"
edge_kind = "PORT"
from_cka = "spec.plane.compose"
to_cka = "spec.axiom.validate"
intent = "spec_plane_compose uses spec_axiom_validate"

[[intra_plane_edges]]
edge_id = "edge_spec_plane_compose_to_spec_diff_compute"
edge_kind = "PORT"
from_cka = "spec.plane.compose"
to_cka = "spec.diff.compute"
intent = "spec_plane_compose uses spec_diff_compute"

[[intra_plane_edges]]
edge_id = "edge_spec_plane_compose_to_spec_pack_iam"
edge_kind = "PORT"
from_cka = "spec.plane.compose"
to_cka = "spec.pack.iam"
intent = "spec_plane_compose uses spec_pack_iam"

[[intra_plane_edges]]
edge_id = "edge_spec_plane_compose_to_spec_pack_port"
edge_kind = "PORT"
from_cka = "spec.plane.compose"
to_cka = "spec.pack.port"
intent = "spec_plane_compose uses spec_pack_port"

[[intra_plane_edges]]
edge_id = "edge_spec_plane_compose_to_spec_schema_bind"
edge_kind = "PORT"
from_cka = "spec.plane.compose"
to_cka = "spec.schema.bind"
intent = "spec_plane_compose uses spec_schema_bind"

[[intra_plane_edges]]
edge_id = "edge_spec_plane_compose_to_spec_store_read"
edge_kind = "PORT"
from_cka = "spec.plane.compose"
to_cka = "spec.store.read"
intent = "spec_plane_compose uses spec_store_read"

[[intra_plane_edges]]
edge_id = "edge_spec_plane_compose_to_spec_store_write"
edge_kind = "PORT"
from_cka = "spec.plane.compose"
to_cka = "spec.store.write"
intent = "spec_plane_compose uses spec_store_write"

[[intra_plane_edges]]
edge_id = "edge_spec_plane_compose_to_spec_wireframe_compile"
edge_kind = "PORT"
from_cka = "spec.plane.compose"
to_cka = "spec.wireframe.compile"
intent = "spec_plane_compose uses spec_wireframe_compile"
