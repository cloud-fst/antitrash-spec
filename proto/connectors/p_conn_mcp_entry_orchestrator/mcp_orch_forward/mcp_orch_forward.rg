[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "mcp_orch_forward.ts"
role = "DOMAIN_CORE"
site_id = "mcp_orch_forward"
human_audit = "PENDING"

[identity.cka_binding]
domain = "mcp"
aggregate = "orch"
action = "forward"

[[allowed_imports]]
target = "impl/p_orchestrator/orch_plane_compose/orch_plane_compose.ts"
source_kind = "CROSS_PLANE_CONNECTOR"
bond_id = "@P_conn_mcp_entry_orchestrator"
reason = "Connector forward to target Domain Plane via @P_conn_mcp_entry_orchestrator."

[[allowed_imports]]
target = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_conn_mcp_orchestrator"
reason = "Inert SSOT reference via ssot_conn_mcp_orchestrator."

[[allowed_imports]]
target = "impl/connectors/p_conn_mcp_entry_orchestrator/mcp_orch_project/mcp_orch_project.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_mcp_orch_forward_to_mcp_orch_project"
reason = "Intra-plane PORT edge edge_mcp_orch_forward_to_mcp_orch_project."

[[interfaces]]
symbol = "forwardProposeStory"
inputs = ["call: ProposeStoryCall"]
outputs = ["ProposeStoryReply"]
intent = "Forward ProposeStory to @P_orchestrator."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "forwardListScenarios"
inputs = ["call: ListScenariosCall"]
outputs = ["ListScenariosReply"]
intent = "Forward ListScenarios to @P_orchestrator."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "forwardStartRun"
inputs = ["call: StartRunCall"]
outputs = ["Promise<StartRunResult>"]
intent = "Forward startRun to @P_orchestrator."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "forwardGetRun"
inputs = ["call: GetRunCall"]
outputs = ["RunStatusResult"]
intent = "Forward getRun to @P_orchestrator."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "forwardResumeRun"
inputs = ["call: ResumeRunCall"]
outputs = ["Promise<RunStatusResult>"]
intent = "Forward resumeRun to @P_orchestrator."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "forwardResolvePageScenarios"
inputs = ["call: ResolveScenariosCall"]
outputs = ["ResolveScenariosReply"]
intent = "Forward resolvePageScenarios to @P_orchestrator."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "forwardRecordExternalRound"
inputs = ["call: RecordExternalRoundCall"]
outputs = ["RecordExternalRoundReply"]
intent = "Forward recordExternalRound to @P_orchestrator."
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
