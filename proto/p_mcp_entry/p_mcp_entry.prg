[identity]
schema_version = "2.0"
schema_type = "PRG"
prg_kind = "PLANE_PRG"
plane_class = "DOMAIN"
law_rank = 10
plane_id = "@P_mcp_entry"
state = "DRAFT"
human_audit = "PENDING"
parent_cka = "NONE"

[identity.cka_binding]
domain = "mcp"
aggregate = "entry"
action = "plane"

[layout]
proto_dir = "proto/p_mcp_entry"
impl_dir = "impl/p_mcp_entry"
test_dir = "test/p_mcp_entry"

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
host_manifests = []
atomic_asset_roots = []

[ast_binding]
port_dto_check = "STRICT"
host_rules = ["PORT sites export type aliases only", "Inert DTOs use readonly fields"]

[capability_whitelist]
allowed_ambient_io = ["CLOCK_ENTROPY", "FILESYSTEM", "HOST_RUNTIME_STATE", "NETWORK", "PROCESS_ENV"]

[domain_invariants]
rules = ["stdout carries MCP JSON-RPC only", "Non-protocol logs go to stderr or the runtime log", "Port conflicts fail loud", "No frontend build pipeline"]

[test_projection]
draft_test_rw = true
acceptance_gate = "OPTIONAL"
notes = ["bun test runs plane-local <stem>.test.ts mirrors"]

[draft_fill_notes]
notes = []

[[sites]]
role = "ADAPTER"
impl_file = "mcp_server_boot.ts"
interface_file = "NONE"
rg_file = "proto/p_mcp_entry/mcp_server_boot/mcp_server_boot.rg"
trg_file = "proto/p_mcp_entry/mcp_server_boot/mcp_server_boot.trg"
topo_subdir = "NONE"
intent = "Process entry for MCP stdio and the preview server."

[sites.cka_binding]
domain = "mcp"
aggregate = "server"
action = "boot"

[[sites]]
role = "ADAPTER"
impl_file = "mcp_tool_dispatch.ts"
interface_file = "NONE"
rg_file = "proto/p_mcp_entry/mcp_tool_dispatch/mcp_tool_dispatch.rg"
trg_file = "proto/p_mcp_entry/mcp_tool_dispatch/mcp_tool_dispatch.trg"
topo_subdir = "NONE"
intent = "Register and dispatch the 15 MCP tools."

[sites.cka_binding]
domain = "mcp"
aggregate = "tool"
action = "dispatch"

[[sites]]
role = "ADAPTER"
impl_file = "mcp_resource_serve.ts"
interface_file = "NONE"
rg_file = "proto/p_mcp_entry/mcp_resource_serve/mcp_resource_serve.rg"
trg_file = "proto/p_mcp_entry/mcp_resource_serve/mcp_resource_serve.trg"
topo_subdir = "NONE"
intent = "Register and serve the MCP resources."

[sites.cka_binding]
domain = "mcp"
aggregate = "resource"
action = "serve"

[[sites]]
role = "ADAPTER"
impl_file = "mcp_preview_serve.ts"
interface_file = "NONE"
rg_file = "proto/p_mcp_entry/mcp_preview_serve/mcp_preview_serve.rg"
trg_file = "proto/p_mcp_entry/mcp_preview_serve/mcp_preview_serve.trg"
topo_subdir = "NONE"
intent = "Loopback Live Playground server: routing, guards, and SSE."

[sites.cka_binding]
domain = "mcp"
aggregate = "preview"
action = "serve"

[[sites]]
role = "PORT"
impl_file = "mcp_playground_port.ts"
interface_file = "NONE"
rg_file = "proto/p_mcp_entry/mcp_playground_port/mcp_playground_port.rg"
trg_file = "proto/p_mcp_entry/mcp_playground_port/mcp_playground_port.trg"
topo_subdir = "NONE"
intent = "Closed view shapes between the Playground server and its renderer."

[sites.cka_binding]
domain = "mcp"
aggregate = "playground"
action = "port"

[[sites]]
role = "DOMAIN_CORE"
impl_file = "mcp_playground_render.ts"
interface_file = "NONE"
rg_file = "proto/p_mcp_entry/mcp_playground_render/mcp_playground_render.rg"
trg_file = "proto/p_mcp_entry/mcp_playground_render/mcp_playground_render.trg"
topo_subdir = "NONE"
intent = "Pure HTML, CSS, and client script of the Live Playground and audit shell."

[sites.cka_binding]
domain = "mcp"
aggregate = "playground"
action = "render"

[[sites]]
role = "ADAPTER"
impl_file = "mcp_prompt_serve.ts"
interface_file = "NONE"
rg_file = "proto/p_mcp_entry/mcp_prompt_serve/mcp_prompt_serve.rg"
trg_file = "proto/p_mcp_entry/mcp_prompt_serve/mcp_prompt_serve.trg"
topo_subdir = "NONE"
intent = "Register the Cursor-as-Brain MCP prompt."

[sites.cka_binding]
domain = "mcp"
aggregate = "prompt"
action = "serve"

[[intra_plane_edges]]
edge_id = "edge_mcp_server_boot_to_mcp_preview_serve"
edge_kind = "PORT"
from_cka = "mcp.server.boot"
to_cka = "mcp.preview.serve"
intent = "mcp_server_boot uses mcp_preview_serve"

[[intra_plane_edges]]
edge_id = "edge_mcp_server_boot_to_mcp_resource_serve"
edge_kind = "PORT"
from_cka = "mcp.server.boot"
to_cka = "mcp.resource.serve"
intent = "mcp_server_boot uses mcp_resource_serve"

[[intra_plane_edges]]
edge_id = "edge_mcp_server_boot_to_mcp_tool_dispatch"
edge_kind = "PORT"
from_cka = "mcp.server.boot"
to_cka = "mcp.tool.dispatch"
intent = "mcp_server_boot uses mcp_tool_dispatch"

[[intra_plane_edges]]
edge_id = "edge_mcp_tool_dispatch_to_mcp_preview_serve"
edge_kind = "PORT"
from_cka = "mcp.tool.dispatch"
to_cka = "mcp.preview.serve"
intent = "mcp_tool_dispatch uses mcp_preview_serve"

[[intra_plane_edges]]
edge_id = "edge_mcp_server_boot_to_mcp_prompt_serve"
edge_kind = "PORT"
from_cka = "mcp.server.boot"
to_cka = "mcp.prompt.serve"
intent = "mcp_server_boot uses mcp_prompt_serve"

[[intra_plane_edges]]
edge_id = "edge_mcp_preview_serve_to_mcp_playground_port"
edge_kind = "PORT"
from_cka = "mcp.preview.serve"
to_cka = "mcp.playground.port"
intent = "mcp_preview_serve uses mcp_playground_port"

[[intra_plane_edges]]
edge_id = "edge_mcp_preview_serve_to_mcp_playground_render"
edge_kind = "PORT"
from_cka = "mcp.preview.serve"
to_cka = "mcp.playground.render"
intent = "mcp_preview_serve uses mcp_playground_render"

[[intra_plane_edges]]
edge_id = "edge_mcp_playground_render_to_mcp_playground_port"
edge_kind = "PORT"
from_cka = "mcp.playground.render"
to_cka = "mcp.playground.port"
intent = "mcp_playground_render uses mcp_playground_port"
