[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "mcp_prompt_serve.ts"
role = "ADAPTER"
site_id = "mcp_prompt_serve"
human_audit = "PENDING"

[identity.cka_binding]
domain = "mcp"
aggregate = "prompt"
action = "serve"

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
target = "@modelcontextprotocol/sdk/server/mcp.js"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "External library @modelcontextprotocol/sdk/server/mcp.js."

[[allowed_imports]]
target = "zod"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "External library zod."

[[interfaces]]
symbol = "registerPrompts"
inputs = ["server: McpServer", "ctx: EntryContext"]
outputs = ["void"]
intent = "Register the playbook_cursor_brain_loop prompt."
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
ambient_io = []
banned_ast = ["SHARED_MUTABLE_GLOBAL", "STDOUT_WRITE"]

[failure_mode]
mode = "THROW_TYPED_ERROR"
error_domain = "McpError"
