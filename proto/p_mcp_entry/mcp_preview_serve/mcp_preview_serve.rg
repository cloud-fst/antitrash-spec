[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "mcp_preview_serve.ts"
role = "ADAPTER"
site_id = "mcp_preview_serve"
human_audit = "PENDING"

[identity.cka_binding]
domain = "mcp"
aggregate = "preview"
action = "serve"

[[allowed_imports]]
target = "impl/connectors/p_conn_mcp_entry_spec_core/mcp_core_forward/mcp_core_forward.ts"
source_kind = "CROSS_PLANE_CONNECTOR"
bond_id = "@P_conn_mcp_entry_spec_core"
reason = "Cross-plane call through @P_conn_mcp_entry_spec_core to mcp_core_forward."

[[allowed_imports]]
target = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_mcp_entry"
reason = "Read-only inert declarations from ssot_mcp_contract."

[[allowed_imports]]
target = "node:fs"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "External library node:fs."

[[allowed_imports]]
target = "node:path"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "External library node:path."

[[allowed_imports]]
target = "impl/connectors/p_conn_mcp_entry_orchestrator/mcp_orch_forward/mcp_orch_forward.ts"
source_kind = "CROSS_PLANE_CONNECTOR"
bond_id = "@P_conn_mcp_entry_orchestrator"
reason = "Start, read, and resume runs via @P_conn_mcp_entry_orchestrator."

[[allowed_imports]]
target = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_mcp_entry"
reason = "Inert SSOT reference via ssot_mcp_entry."

[[allowed_imports]]
target = "impl/p_mcp_entry/mcp_playground_port/mcp_playground_port.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_mcp_preview_serve_to_mcp_playground_port"
reason = "Intra-plane PORT edge edge_mcp_preview_serve_to_mcp_playground_port."

[[allowed_imports]]
target = "impl/p_mcp_entry/mcp_playground_render/mcp_playground_render.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_mcp_preview_serve_to_mcp_playground_render"
reason = "Intra-plane PORT edge edge_mcp_preview_serve_to_mcp_playground_render."

[[allowed_imports]]
target = "zod"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "External library zod."

[[interfaces]]
symbol = "PreviewPortError"
inputs = []
outputs = ["PreviewPortError"]
intent = "Public surface PreviewPortError of mcp_preview_serve."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "PreviewServer"
inputs = []
outputs = ["PreviewServer"]
intent = "Public surface PreviewServer of mcp_preview_serve."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "publishPreview"
inputs = ["ctx: EntryContext", "r: Rendered", "view: RenderCall[\"view\"]"]
outputs = ["{ path: string; url: string }"]
intent = "Public surface publishPreview of mcp_preview_serve."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "startPreviewServer"
inputs = ["ctx: EntryContext"]
outputs = ["PreviewServer"]
intent = "Serve the Live Playground pages, guarded API, and SSE on 127.0.0.1 with one shared watcher per page."
requires = []
ensures = []
invariant = []

[algorithm]
strategy = "KEYED_LOOKUP"
time_complexity = "O(n)"
space_complexity = "O(n)"

[memory_and_effects]
memory_policy = "HEAP_ALLOWED"
ownership_model = "VALUE_COPY"
global_state = "FORBIDDEN"
mutation = "LOCAL_EPHEMERAL"
ambient_io = ["NETWORK", "FILESYSTEM", "HOST_RUNTIME_STATE"]
banned_ast = ["SHARED_MUTABLE_GLOBAL", "STDOUT_WRITE"]

[failure_mode]
mode = "THROW_TYPED_ERROR"
error_domain = "PreviewPortError"
