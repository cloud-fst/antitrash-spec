[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "mcp_tool_dispatch.ts"
role = "ADAPTER"
site_id = "mcp_tool_dispatch"
human_audit = "PENDING"

[identity.cka_binding]
domain = "mcp"
aggregate = "tool"
action = "dispatch"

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
target = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_mcp_entry"
reason = "Inert SSOT reference via ssot_mcp_entry."

[[allowed_imports]]
target = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_mcp_entry"
reason = "Inert SSOT reference via ssot_mcp_entry."

[[allowed_imports]]
target = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_mcp_entry"
reason = "Inert SSOT reference via ssot_mcp_entry."

[[allowed_imports]]
target = "impl/p_ssot/ssot_rule_catalog/ssot_rule_catalog.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_mcp_entry"
reason = "Inert SSOT reference via ssot_mcp_entry."

[[allowed_imports]]
target = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_mcp_entry"
reason = "Inert SSOT reference via ssot_mcp_entry."

[[allowed_imports]]
target = "impl/p_mcp_entry/mcp_preview_serve/mcp_preview_serve.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_mcp_tool_dispatch_to_mcp_preview_serve"
reason = "Intra-plane PORT edge edge_mcp_tool_dispatch_to_mcp_preview_serve."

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

[[allowed_imports]]
target = "zod"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "External package zod."

[[allowed_imports]]
target = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_mcp_entry"
reason = "Inert SSOT reference via ssot_mcp_entry."

[[interfaces]]
symbol = "registerTools"
inputs = ["server: McpServer", "ctx: EntryContext"]
outputs = ["void"]
intent = "Register the 11 canonical tools, including flow_resolve_scenarios and flow_record_round, plus 4 legacy aliases, for 15 tools in total."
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
ambient_io = ["NETWORK", "FILESYSTEM"]
banned_ast = ["SHARED_MUTABLE_GLOBAL", "STDOUT_WRITE"]

[failure_mode]
mode = "RETURN_STATUS"
error_domain = "CallToolResult"
