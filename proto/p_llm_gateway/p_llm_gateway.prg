[identity]
schema_version = "2.0"
schema_type = "PRG"
prg_kind = "PLANE_PRG"
plane_class = "DOMAIN"
law_rank = 10
plane_id = "@P_llm_gateway"
state = "DRAFT"
human_audit = "PENDING"
parent_cka = "NONE"

[identity.cka_binding]
domain = "gateway"
aggregate = "llm"
action = "plane"

[layout]
proto_dir = "proto/p_llm_gateway"
impl_dir = "impl/p_llm_gateway"
test_dir = "test/p_llm_gateway"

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
host_manifests = ["impl/p_llm_gateway/gateway_route_load/models.example.json"]
atomic_asset_roots = []

[ast_binding]
port_dto_check = "STRICT"
host_rules = ["PORT sites export type aliases only", "Inert DTOs use readonly fields"]

[capability_whitelist]
allowed_ambient_io = ["CLOCK_ENTROPY", "FILESYSTEM", "NETWORK", "PROCESS_ENV"]

[domain_invariants]
rules = ["No conversation history is retained", "No dependency on @P_spec_core", "Vendor SDK imports only in gateway_provider_call", "Trace lines never contain API keys or headers", "No console output on stdout"]

[test_projection]
draft_test_rw = true
acceptance_gate = "OPTIONAL"
notes = ["bun test runs plane-local <stem>.test.ts mirrors"]

[draft_fill_notes]
notes = ["Composition adapter wires DOMAIN_CORE collaborators so that Sec. 1.1.1(2) holds"]

[[sites]]
role = "PORT"
impl_file = "gateway_invoke_port.ts"
interface_file = "NONE"
rg_file = "proto/p_llm_gateway/gateway_invoke_port/gateway_invoke_port.rg"
trg_file = "proto/p_llm_gateway/gateway_invoke_port/gateway_invoke_port.trg"
topo_subdir = "NONE"
intent = "Abstract structured invocation port."

[sites.cka_binding]
domain = "gateway"
aggregate = "invoke"
action = "port"

[[sites]]
role = "PORT"
impl_file = "gateway_provider_port.ts"
interface_file = "NONE"
rg_file = "proto/p_llm_gateway/gateway_provider_port/gateway_provider_port.rg"
trg_file = "proto/p_llm_gateway/gateway_provider_port/gateway_provider_port.trg"
topo_subdir = "NONE"
intent = "Abstract model provider port."

[sites.cka_binding]
domain = "gateway"
aggregate = "provider"
action = "port"

[[sites]]
role = "PORT"
impl_file = "gateway_route_port.ts"
interface_file = "NONE"
rg_file = "proto/p_llm_gateway/gateway_route_port/gateway_route_port.rg"
trg_file = "proto/p_llm_gateway/gateway_route_port/gateway_route_port.trg"
topo_subdir = "NONE"
intent = "Closed role routing config shape."

[sites.cka_binding]
domain = "gateway"
aggregate = "route"
action = "port"

[[sites]]
role = "PORT"
impl_file = "gateway_trace_port.ts"
interface_file = "NONE"
rg_file = "proto/p_llm_gateway/gateway_trace_port/gateway_trace_port.rg"
trg_file = "proto/p_llm_gateway/gateway_trace_port/gateway_trace_port.trg"
topo_subdir = "NONE"
intent = "Abstract trace sink port."

[sites.cka_binding]
domain = "gateway"
aggregate = "trace"
action = "port"

[[sites]]
role = "DOMAIN_CORE"
impl_file = "gateway_invoke_core.ts"
interface_file = "NONE"
rg_file = "proto/p_llm_gateway/gateway_invoke_core/gateway_invoke_core.rg"
trg_file = "proto/p_llm_gateway/gateway_invoke_core/gateway_invoke_core.trg"
topo_subdir = "NONE"
intent = "Retry, repair, and budget policy for one structured call."

[sites.cka_binding]
domain = "gateway"
aggregate = "invoke"
action = "core"

[[sites]]
role = "ADAPTER"
impl_file = "gateway_route_load.ts"
interface_file = "NONE"
rg_file = "proto/p_llm_gateway/gateway_route_load/gateway_route_load.rg"
trg_file = "proto/p_llm_gateway/gateway_route_load/gateway_route_load.trg"
topo_subdir = "NONE"
intent = "Load the role routing config."

[sites.cka_binding]
domain = "gateway"
aggregate = "route"
action = "load"

[[sites]]
role = "ADAPTER"
impl_file = "gateway_provider_call.ts"
interface_file = "NONE"
rg_file = "proto/p_llm_gateway/gateway_provider_call/gateway_provider_call.rg"
trg_file = "proto/p_llm_gateway/gateway_provider_call/gateway_provider_call.trg"
topo_subdir = "NONE"
intent = "Provider dispatch over the Vercel AI SDK."

[sites.cka_binding]
domain = "gateway"
aggregate = "provider"
action = "call"

[[sites]]
role = "ADAPTER"
impl_file = "gateway_trace_write.ts"
interface_file = "NONE"
rg_file = "proto/p_llm_gateway/gateway_trace_write/gateway_trace_write.rg"
trg_file = "proto/p_llm_gateway/gateway_trace_write/gateway_trace_write.trg"
topo_subdir = "NONE"
intent = "Append one secret-free trace line."

[sites.cka_binding]
domain = "gateway"
aggregate = "trace"
action = "write"

[[sites]]
role = "ADAPTER"
impl_file = "gateway_plane_compose.ts"
interface_file = "NONE"
rg_file = "proto/p_llm_gateway/gateway_plane_compose/gateway_plane_compose.rg"
trg_file = "proto/p_llm_gateway/gateway_plane_compose/gateway_plane_compose.trg"
topo_subdir = "NONE"
intent = "Composition root exposing invokeStructured as the only upward surface."

[sites.cka_binding]
domain = "gateway"
aggregate = "plane"
action = "compose"

[[intra_plane_edges]]
edge_id = "edge_gateway_invoke_port_to_gateway_provider_port"
edge_kind = "PORT"
from_cka = "gateway.invoke.port"
to_cka = "gateway.provider.port"
intent = "gateway_invoke_port uses gateway_provider_port"

[[intra_plane_edges]]
edge_id = "edge_gateway_invoke_port_to_gateway_route_port"
edge_kind = "PORT"
from_cka = "gateway.invoke.port"
to_cka = "gateway.route.port"
intent = "gateway_invoke_port uses gateway_route_port"

[[intra_plane_edges]]
edge_id = "edge_gateway_invoke_port_to_gateway_trace_port"
edge_kind = "PORT"
from_cka = "gateway.invoke.port"
to_cka = "gateway.trace.port"
intent = "gateway_invoke_port uses gateway_trace_port"

[[intra_plane_edges]]
edge_id = "edge_gateway_provider_port_to_gateway_route_port"
edge_kind = "PORT"
from_cka = "gateway.provider.port"
to_cka = "gateway.route.port"
intent = "gateway_provider_port uses gateway_route_port"

[[intra_plane_edges]]
edge_id = "edge_gateway_invoke_core_to_gateway_invoke_port"
edge_kind = "PORT"
from_cka = "gateway.invoke.core"
to_cka = "gateway.invoke.port"
intent = "gateway_invoke_core uses gateway_invoke_port"

[[intra_plane_edges]]
edge_id = "edge_gateway_invoke_core_to_gateway_provider_port"
edge_kind = "PORT"
from_cka = "gateway.invoke.core"
to_cka = "gateway.provider.port"
intent = "gateway_invoke_core uses gateway_provider_port"

[[intra_plane_edges]]
edge_id = "edge_gateway_invoke_core_to_gateway_route_port"
edge_kind = "PORT"
from_cka = "gateway.invoke.core"
to_cka = "gateway.route.port"
intent = "gateway_invoke_core uses gateway_route_port"

[[intra_plane_edges]]
edge_id = "edge_gateway_invoke_core_to_gateway_trace_port"
edge_kind = "PORT"
from_cka = "gateway.invoke.core"
to_cka = "gateway.trace.port"
intent = "gateway_invoke_core uses gateway_trace_port"

[[intra_plane_edges]]
edge_id = "edge_gateway_route_load_to_gateway_route_port"
edge_kind = "PORT"
from_cka = "gateway.route.load"
to_cka = "gateway.route.port"
intent = "gateway_route_load uses gateway_route_port"

[[intra_plane_edges]]
edge_id = "edge_gateway_provider_call_to_gateway_provider_port"
edge_kind = "PORT"
from_cka = "gateway.provider.call"
to_cka = "gateway.provider.port"
intent = "gateway_provider_call uses gateway_provider_port"

[[intra_plane_edges]]
edge_id = "edge_gateway_provider_call_to_gateway_route_port"
edge_kind = "PORT"
from_cka = "gateway.provider.call"
to_cka = "gateway.route.port"
intent = "gateway_provider_call uses gateway_route_port"

[[intra_plane_edges]]
edge_id = "edge_gateway_trace_write_to_gateway_trace_port"
edge_kind = "PORT"
from_cka = "gateway.trace.write"
to_cka = "gateway.trace.port"
intent = "gateway_trace_write uses gateway_trace_port"

[[intra_plane_edges]]
edge_id = "edge_gateway_plane_compose_to_gateway_invoke_core"
edge_kind = "PORT"
from_cka = "gateway.plane.compose"
to_cka = "gateway.invoke.core"
intent = "gateway_plane_compose uses gateway_invoke_core"

[[intra_plane_edges]]
edge_id = "edge_gateway_plane_compose_to_gateway_invoke_port"
edge_kind = "PORT"
from_cka = "gateway.plane.compose"
to_cka = "gateway.invoke.port"
intent = "gateway_plane_compose uses gateway_invoke_port"

[[intra_plane_edges]]
edge_id = "edge_gateway_plane_compose_to_gateway_provider_call"
edge_kind = "PORT"
from_cka = "gateway.plane.compose"
to_cka = "gateway.provider.call"
intent = "gateway_plane_compose uses gateway_provider_call"

[[intra_plane_edges]]
edge_id = "edge_gateway_plane_compose_to_gateway_route_load"
edge_kind = "PORT"
from_cka = "gateway.plane.compose"
to_cka = "gateway.route.load"
intent = "gateway_plane_compose uses gateway_route_load"

[[intra_plane_edges]]
edge_id = "edge_gateway_plane_compose_to_gateway_trace_write"
edge_kind = "PORT"
from_cka = "gateway.plane.compose"
to_cka = "gateway.trace.write"
intent = "gateway_plane_compose uses gateway_trace_write"
