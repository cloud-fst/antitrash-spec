[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "mcp_handoff_forward.ts"
role = "DOMAIN_CORE"
site_id = "mcp_handoff_forward"
human_audit = "PENDING"

[identity.cka_binding]
domain = "mcp"
aggregate = "handoff"
action = "forward"

[[allowed_imports]]
target = "impl/p_handoff_gate/handoff_plane_compose/handoff_plane_compose.ts"
source_kind = "CROSS_PLANE_CONNECTOR"
bond_id = "@P_conn_mcp_entry_handoff_gate"
reason = "Connector forward to target Domain Plane via @P_conn_mcp_entry_handoff_gate."

[[allowed_imports]]
target = "impl/p_ssot/ssot_handoff_contract/ssot_handoff_contract.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_conn_mcp_handoff_gate"
reason = "Inert SSOT reference via ssot_conn_mcp_handoff_gate."

[[allowed_imports]]
target = "impl/connectors/p_conn_mcp_entry_handoff_gate/mcp_handoff_project/mcp_handoff_project.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_mcp_handoff_forward_to_mcp_handoff_project"
reason = "Intra-plane PORT edge edge_mcp_handoff_forward_to_mcp_handoff_project."

[[interfaces]]
symbol = "forwardVerifyJoin"
inputs = ["call: JoinVerifyCall"]
outputs = ["JoinVerifyResult"]
intent = "Forward verifyHandoffJoin to @P_handoff_gate."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "forwardReadHandoff"
inputs = ["call: HandoffReadCall"]
outputs = ["HandoffReadResult"]
intent = "Forward readHandoffBundle to @P_handoff_gate."
requires = []
ensures = []
invariant = []

[algorithm]
strategy = "STRAIGHT_LINE_PROJECTION"
time_complexity = "O(1)"
space_complexity = "O(1)"

[memory_and_effects]
memory_policy = "HEAP_ALLOWED"
ownership_model = "VALUE_COPY"
global_state = "FORBIDDEN"
mutation = "PURE"
ambient_io = []
banned_ast = ["SHARED_MUTABLE_GLOBAL", "AMBIENT_IO_CALL", "STDOUT_WRITE"]

[failure_mode]
mode = "NOEXCEPT_TOTAL"
error_domain = "NONE"
