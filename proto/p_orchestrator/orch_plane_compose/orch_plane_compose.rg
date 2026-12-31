[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "orch_plane_compose.ts"
role = "ADAPTER"
site_id = "orch_plane_compose"
human_audit = "PENDING"

[identity.cka_binding]
domain = "orch"
aggregate = "plane"
action = "compose"

[[allowed_imports]]
target = "impl/connectors/p_conn_orchestrator_spec_core/orch_core_forward/orch_core_forward.ts"
source_kind = "CROSS_PLANE_CONNECTOR"
bond_id = "@P_conn_orchestrator_spec_core"
reason = "Cross-plane call via @P_conn_orchestrator_spec_core."

[[allowed_imports]]
target = "impl/connectors/p_conn_orchestrator_llm_gateway/orch_gateway_forward/orch_gateway_forward.ts"
source_kind = "CROSS_PLANE_CONNECTOR"
bond_id = "@P_conn_orchestrator_llm_gateway"
reason = "Cross-plane call via @P_conn_orchestrator_llm_gateway."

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
target = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_orchestrator"
reason = "Inert SSOT reference via ssot_orchestrator."

[[allowed_imports]]
target = "impl/p_orchestrator/orch_pipeline_port/orch_pipeline_port.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_orch_plane_compose_to_orch_pipeline_port"
reason = "Intra-plane PORT edge edge_orch_plane_compose_to_orch_pipeline_port."

[[allowed_imports]]
target = "impl/p_orchestrator/orch_pipeline_run/orch_pipeline_run.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_orch_plane_compose_to_orch_pipeline_run"
reason = "Intra-plane PORT edge edge_orch_plane_compose_to_orch_pipeline_run."

[[allowed_imports]]
target = "impl/p_orchestrator/orch_prompt_assemble/orch_prompt_assemble.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_orch_plane_compose_to_orch_prompt_assemble"
reason = "Intra-plane PORT edge edge_orch_plane_compose_to_orch_prompt_assemble."

[[allowed_imports]]
target = "impl/p_orchestrator/orch_run_dispatch/orch_run_dispatch.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_orch_plane_compose_to_orch_run_dispatch"
reason = "Intra-plane PORT edge edge_orch_plane_compose_to_orch_run_dispatch."

[[allowed_imports]]
target = "impl/p_orchestrator/orch_run_port/orch_run_port.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_orch_plane_compose_to_orch_run_port"
reason = "Intra-plane PORT edge edge_orch_plane_compose_to_orch_run_port."

[[allowed_imports]]
target = "impl/p_orchestrator/orch_run_store/orch_run_store.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_orch_plane_compose_to_orch_run_store"
reason = "Intra-plane PORT edge edge_orch_plane_compose_to_orch_run_store."

[[allowed_imports]]
target = "impl/p_orchestrator/orch_scenario_load/orch_scenario_load.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_orch_plane_compose_to_orch_scenario_load"
reason = "Intra-plane PORT edge edge_orch_plane_compose_to_orch_scenario_load."

[[allowed_imports]]
target = "impl/p_orchestrator/orch_skill_load/orch_skill_load.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_orch_plane_compose_to_orch_skill_load"
reason = "Intra-plane PORT edge edge_orch_plane_compose_to_orch_skill_load."

[[allowed_imports]]
target = "impl/p_orchestrator/orch_snapshot_write/orch_snapshot_write.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_orch_plane_compose_to_orch_snapshot_write"
reason = "Intra-plane PORT edge edge_orch_plane_compose_to_orch_snapshot_write."

[[interfaces]]
symbol = "proposeStory"
inputs = ["call: ProposeCall"]
outputs = ["Promise<ProposeResult>"]
intent = "Run the composed pipeline."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "startRun"
inputs = ["call: StartRunCall"]
outputs = ["Promise<StartRunResult>"]
intent = "Start a sync or async flow_propose_story run with checkpointing."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "getRun"
inputs = ["call: GetRunCall"]
outputs = ["RunStatusResult"]
intent = "Read persisted FSM state of a run."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "resumeRun"
inputs = ["call: ResumeRunCall"]
outputs = ["Promise<RunStatusResult>"]
intent = "Resume a paused, failed, or crash-zombie run from last completed checkpoint."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "listScenarios"
inputs = ["query: ScenarioQuery"]
outputs = ["ScenarioListResult"]
intent = "Resolve scenarios for the spec://scenarios/{category} resource."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "resolvePageScenarios"
inputs = ["call: ResolvePageScenariosCall"]
outputs = ["ResolvePageScenariosResult"]
intent = "Derive page traits and resolve bounded scenarios for one round."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "recordExternalRound"
inputs = ["call: RecordRoundCall"]
outputs = ["RecordRoundResult"]
intent = "Judge, diff, and persist one externally driven round."
requires = []
ensures = []
invariant = []

[algorithm]
strategy = "DELEGATE_FORWARD"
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
mode = "RETURN_STATUS"
error_domain = "ProposeResult"
