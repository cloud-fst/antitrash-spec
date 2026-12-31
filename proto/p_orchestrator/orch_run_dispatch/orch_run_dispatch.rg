[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "orch_run_dispatch.ts"
role = "ADAPTER"
site_id = "orch_run_dispatch"
human_audit = "PENDING"

[identity.cka_binding]
domain = "orch"
aggregate = "run"
action = "dispatch"

[[allowed_imports]]
target = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_orchestrator"
reason = "Inert SSOT reference via ssot_orchestrator."

[[allowed_imports]]
target = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_orchestrator"
reason = "Inert SSOT reference via ssot_orchestrator."

[[allowed_imports]]
target = "impl/p_orchestrator/orch_pipeline_port/orch_pipeline_port.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_orch_run_dispatch_to_orch_pipeline_port"
reason = "Intra-plane PORT edge edge_orch_run_dispatch_to_orch_pipeline_port."

[[allowed_imports]]
target = "impl/p_orchestrator/orch_pipeline_run/orch_pipeline_run.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_orch_run_dispatch_to_orch_pipeline_run"
reason = "Intra-plane PORT edge edge_orch_run_dispatch_to_orch_pipeline_run."

[[allowed_imports]]
target = "impl/p_orchestrator/orch_run_port/orch_run_port.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_orch_run_dispatch_to_orch_run_port"
reason = "Intra-plane PORT edge edge_orch_run_dispatch_to_orch_run_port."

[[allowed_imports]]
target = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_orchestrator"
reason = "Inert SSOT reference via ssot_orchestrator."

[[allowed_imports]]
target = "impl/p_ssot/ssot_rule_catalog/ssot_rule_catalog.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_orchestrator"
reason = "Inert SSOT reference via ssot_orchestrator."

[[interfaces]]
symbol = "createRunDispatcher"
inputs = ["deps: DispatcherDeps", "store: RunStore", "writeSnapshot: WriteRoundSnapshot"]
outputs = ["RunDispatcher"]
intent = "Create the run dispatcher: one synchronous run and page claim with a global cap on every entry point, PID-checked zombie takeover, resume and budget caps, and external round recording."
requires = []
ensures = []
invariant = []

[algorithm]
strategy = "BOUNDED_ITERATION"
time_complexity = "O(r)"
space_complexity = "O(r)"

[memory_and_effects]
memory_policy = "HEAP_ALLOWED"
ownership_model = "VALUE_COPY"
global_state = "FORBIDDEN"
mutation = "LOCAL_EPHEMERAL"
ambient_io = ["CLOCK_ENTROPY", "HOST_RUNTIME_STATE"]
banned_ast = ["SHARED_MUTABLE_GLOBAL", "STDOUT_WRITE"]

[failure_mode]
mode = "RETURN_STATUS"
error_domain = "RunStatusResult"
