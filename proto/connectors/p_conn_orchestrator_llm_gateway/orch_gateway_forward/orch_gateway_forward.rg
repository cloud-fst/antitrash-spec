[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "orch_gateway_forward.ts"
role = "DOMAIN_CORE"
site_id = "orch_gateway_forward"
human_audit = "PENDING"

[identity.cka_binding]
domain = "orch"
aggregate = "gateway"
action = "forward"

[[allowed_imports]]
target = "impl/p_llm_gateway/gateway_plane_compose/gateway_plane_compose.ts"
source_kind = "CROSS_PLANE_CONNECTOR"
bond_id = "@P_conn_orchestrator_llm_gateway"
reason = "Cross-plane call through @P_conn_orchestrator_llm_gateway to gateway_plane_compose."

[[allowed_imports]]
target = "impl/connectors/p_conn_orchestrator_llm_gateway/orch_gateway_project/orch_gateway_project.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_orch_gateway_forward_to_orch_gateway_project"
reason = "Intra-plane use of orch_gateway_project."

[[interfaces]]
symbol = "forwardInvokeStructured"
inputs = ["call: InvokeStructuredCall"]
outputs = ["InvokeStructuredReply"]
intent = "Forward InvokeStructured to @P_llm_gateway."
requires = []
ensures = []
invariant = []

[algorithm]
strategy = "DELEGATE_FORWARD"
time_complexity = "O(1)"
space_complexity = "O(1)"

[memory_and_effects]
memory_policy = "NONE"
ownership_model = "VALUE_COPY"
global_state = "FORBIDDEN"
mutation = "PURE"
ambient_io = []
banned_ast = ["SHARED_MUTABLE_GLOBAL", "AMBIENT_IO_CALL", "STDOUT_WRITE"]

[failure_mode]
mode = "NOEXCEPT_TOTAL"
error_domain = "NONE"
