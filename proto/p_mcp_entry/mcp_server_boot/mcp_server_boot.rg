[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "mcp_server_boot.ts"
role = "ADAPTER"
site_id = "mcp_server_boot"
human_audit = "PENDING"

[identity.cka_binding]
domain = "mcp"
aggregate = "server"
action = "boot"

[[allowed_imports]]
target = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_mcp_entry"
reason = "Read-only inert declarations from ssot_mcp_contract."

[[allowed_imports]]
target = "impl/p_mcp_entry/mcp_preview_serve/mcp_preview_serve.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_mcp_server_boot_to_mcp_preview_serve"
reason = "Intra-plane use of mcp_preview_serve."

[[allowed_imports]]
target = "impl/p_mcp_entry/mcp_resource_serve/mcp_resource_serve.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_mcp_server_boot_to_mcp_resource_serve"
reason = "Intra-plane use of mcp_resource_serve."

[[allowed_imports]]
target = "impl/p_mcp_entry/mcp_tool_dispatch/mcp_tool_dispatch.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_mcp_server_boot_to_mcp_tool_dispatch"
reason = "Intra-plane use of mcp_tool_dispatch."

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
target = "@modelcontextprotocol/sdk/server/mcp.js"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "External library @modelcontextprotocol/sdk/server/mcp.js."

[[allowed_imports]]
target = "@modelcontextprotocol/sdk/server/stdio.js"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "External library @modelcontextprotocol/sdk/server/stdio.js."

[[allowed_imports]]
target = "@modelcontextprotocol/sdk/shared/transport.js"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "External library @modelcontextprotocol/sdk/shared/transport.js."

[[allowed_imports]]
target = "impl/p_mcp_entry/mcp_prompt_serve/mcp_prompt_serve.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_mcp_server_boot_to_mcp_prompt_serve"
reason = "Intra-plane PORT edge edge_mcp_server_boot_to_mcp_prompt_serve."

[[interfaces]]
symbol = "BootedServer"
inputs = []
outputs = ["BootedServer"]
intent = "Public surface BootedServer of mcp_server_boot."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "BootError"
inputs = []
outputs = ["BootError"]
intent = "Public surface BootError of mcp_server_boot."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "bootServer"
inputs = ["env: Record<string, string | undefined>"]
outputs = ["Promise<BootedServer>"]
intent = "Boot MCP stdio and preview."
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
global_state = "FORBIDDEN"
mutation = "LOCAL_EPHEMERAL"
ambient_io = ["NETWORK", "PROCESS_ENV", "HOST_RUNTIME_STATE", "FILESYSTEM", "CLOCK_ENTROPY"]
banned_ast = ["SHARED_MUTABLE_GLOBAL", "STDOUT_WRITE"]

[failure_mode]
mode = "ABORT_FATAL"
error_domain = "BootError"
