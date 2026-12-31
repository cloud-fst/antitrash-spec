[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "mcp_playground_render.ts"
role = "DOMAIN_CORE"
site_id = "mcp_playground_render"
human_audit = "PENDING"

[identity.cka_binding]
domain = "mcp"
aggregate = "playground"
action = "render"

[[allowed_imports]]
target = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_mcp_entry"
reason = "Inert SSOT reference via ssot_mcp_entry."

[[allowed_imports]]
target = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_mcp_entry"
reason = "Inert SSOT reference via ssot_mcp_entry."

[[allowed_imports]]
target = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_mcp_entry"
reason = "Inert SSOT reference via ssot_mcp_entry."

[[allowed_imports]]
target = "impl/p_mcp_entry/mcp_playground_port/mcp_playground_port.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_mcp_playground_render_to_mcp_playground_port"
reason = "Intra-plane PORT edge edge_mcp_playground_render_to_mcp_playground_port."

[[interfaces]]
symbol = "PLAYGROUND_JS"
inputs = []
outputs = ["string"]
intent = "Client script served at /assets/playground.js. Dynamic text reaches the DOM only as textContent or an allowlisted attribute."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "PLAYGROUND_CSS"
inputs = []
outputs = ["string"]
intent = "Stylesheet served at /assets/playground.css."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "renderIndexPage"
inputs = ["view: IndexPageView"]
outputs = ["string"]
intent = "Index page with zero inline script or style."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "renderPlaygroundPage"
inputs = ["view: PlaygroundPageView"]
outputs = ["string"]
intent = "Three-column war room page with zero inline script or style."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "wrapWireframe"
inputs = ["r: Rendered"]
outputs = ["string"]
intent = "Wrap a compiled wireframe in the sandboxed audit shell."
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
global_state = "READ_ONLY_CONST"
mutation = "PURE"
ambient_io = []
banned_ast = ["SHARED_MUTABLE_GLOBAL", "AMBIENT_IO_CALL", "STDOUT_WRITE"]

[failure_mode]
mode = "CALLER_PRECONDITION"
error_domain = "NONE"
