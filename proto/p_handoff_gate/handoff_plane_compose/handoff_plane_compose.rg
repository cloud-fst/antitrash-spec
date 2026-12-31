[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "handoff_plane_compose.ts"
role = "ADAPTER"
site_id = "handoff_plane_compose"
human_audit = "PENDING"

[identity.cka_binding]
domain = "handoff"
aggregate = "plane"
action = "compose"

[[allowed_imports]]
target = "impl/connectors/p_conn_handoff_gate_design_core/handoff_design_forward/handoff_design_forward.ts"
source_kind = "CROSS_PLANE_CONNECTOR"
bond_id = "@P_conn_handoff_gate_design_core"
reason = "Cross-plane call via @P_conn_handoff_gate_design_core."

[[allowed_imports]]
target = "impl/connectors/p_conn_handoff_gate_spec_core/handoff_core_forward/handoff_core_forward.ts"
source_kind = "CROSS_PLANE_CONNECTOR"
bond_id = "@P_conn_handoff_gate_spec_core"
reason = "Cross-plane call via @P_conn_handoff_gate_spec_core."

[[allowed_imports]]
target = "impl/p_ssot/ssot_handoff_contract/ssot_handoff_contract.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_handoff_gate"
reason = "Inert SSOT reference via ssot_handoff_gate."

[[allowed_imports]]
target = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_handoff_gate"
reason = "Inert SSOT reference via ssot_handoff_gate."

[[allowed_imports]]
target = "impl/p_handoff_gate/handoff_join_verify/handoff_join_verify.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_handoff_plane_compose_to_handoff_join_verify"
reason = "Intra-plane PORT edge edge_handoff_plane_compose_to_handoff_join_verify."

[[allowed_imports]]
target = "impl/p_handoff_gate/handoff_store_io/handoff_store_io.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_handoff_plane_compose_to_handoff_store_io"
reason = "Intra-plane PORT edge edge_handoff_plane_compose_to_handoff_store_io."

[[interfaces]]
symbol = "verifyHandoffJoin"
inputs = ["call: JoinVerifyCall"]
outputs = ["JoinVerifyResult"]
intent = "Load Line A and Line B artifacts via connectors, execute pure join verification, and persist verified join record."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "readHandoffBundle"
inputs = ["call: HandoffReadCall"]
outputs = ["HandoffReadResult"]
intent = "Read sealed FrontendHandoffBundle (returns BUNDLE_NOT_FOUND in Phase I)."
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
mutation = "PURE"
ambient_io = []
banned_ast = ["SHARED_MUTABLE_GLOBAL", "AMBIENT_IO_CALL", "STDOUT_WRITE"]

[failure_mode]
mode = "RETURN_STATUS"
error_domain = "JoinVerifyResult"
