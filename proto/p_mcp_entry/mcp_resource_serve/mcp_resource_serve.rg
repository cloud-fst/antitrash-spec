[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "mcp_resource_serve.ts"
role = "ADAPTER"
site_id = "mcp_resource_serve"
human_audit = "PENDING"

[identity.cka_binding]
domain = "mcp"
aggregate = "resource"
action = "serve"

[[allowed_imports]]
target = "impl/connectors/p_conn_mcp_entry_design_core/mcp_design_forward/mcp_design_forward.ts"
source_kind = "CROSS_PLANE_CONNECTOR"
bond_id = "@P_conn_mcp_entry_design_core"
reason = "Cross-plane call via @P_conn_mcp_entry_design_core."

[[allowed_imports]]
target = "impl/connectors/p_conn_mcp_entry_handoff_gate/mcp_handoff_forward/mcp_handoff_forward.ts"
source_kind = "CROSS_PLANE_CONNECTOR"
bond_id = "@P_conn_mcp_entry_handoff_gate"
reason = "Cross-plane call via @P_conn_mcp_entry_handoff_gate."

[[allowed_imports]]
target = "impl/connectors/p_conn_mcp_entry_orchestrator/mcp_orch_forward/mcp_orch_forward.ts"
source_kind = "CROSS_PLANE_CONNECTOR"
bond_id = "@P_conn_mcp_entry_orchestrator"
reason = "Cross-plane call via @P_conn_mcp_entry_orchestrator."

[[allowed_imports]]
target = "impl/connectors/p_conn_mcp_entry_spec_core/mcp_core_forward/mcp_core_forward.ts"
source_kind = "CROSS_PLANE_CONNECTOR"
bond_id = "@P_conn_mcp_entry_spec_core"
reason = "Cross-plane call via @P_conn_mcp_entry_spec_core."

[[allowed_imports]]
target = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_mcp_entry"
reason = "Inert SSOT reference via ssot_mcp_entry."

[[allowed_imports]]
target = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_mcp_entry"
reason = "Inert SSOT reference via ssot_mcp_entry."

[[allowed_imports]]
target = "@modelcontextprotocol/sdk/server/mcp.js"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "External package @modelcontextprotocol/sdk/server/mcp.js."

[[allowed_imports]]
target = "@modelcontextprotocol/sdk/types.js"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "External package @modelcontextprotocol/sdk/types.js."

[[interfaces]]
symbol = "registerResources"
inputs = ["server: McpServer", "ctx: EntryContext"]
outputs = ["void"]
intent = "Register spec:// resources."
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
ambient_io = ["FILESYSTEM"]
banned_ast = ["SHARED_MUTABLE_GLOBAL", "STDOUT_WRITE"]

[failure_mode]
mode = "THROW_TYPED_ERROR"
error_domain = "McpError"
