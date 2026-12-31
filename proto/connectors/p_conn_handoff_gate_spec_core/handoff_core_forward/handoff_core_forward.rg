[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "handoff_core_forward.ts"
role = "DOMAIN_CORE"
site_id = "handoff_core_forward"
human_audit = "PENDING"

[identity.cka_binding]
domain = "handoff"
aggregate = "core"
action = "forward"

[[allowed_imports]]
target = "impl/p_spec_core/spec_plane_compose/spec_plane_compose.ts"
source_kind = "CROSS_PLANE_CONNECTOR"
bond_id = "@P_conn_handoff_gate_spec_core"
reason = "Connector forward to target Domain Plane via @P_conn_handoff_gate_spec_core."

[[allowed_imports]]
target = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_conn_handoff_spec_core"
reason = "Inert SSOT reference via ssot_conn_handoff_spec_core."

[[allowed_imports]]
target = "impl/connectors/p_conn_handoff_gate_spec_core/handoff_core_project/handoff_core_project.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_handoff_core_forward_to_handoff_core_project"
reason = "Intra-plane PORT edge edge_handoff_core_forward_to_handoff_core_project."

[[interfaces]]
symbol = "forwardReadSpec"
inputs = ["call: SpecReadCall"]
outputs = ["SpecReadResult"]
intent = "Forward readSpec to @P_spec_core."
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
