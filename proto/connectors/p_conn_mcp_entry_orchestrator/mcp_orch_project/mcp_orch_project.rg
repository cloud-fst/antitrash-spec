[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "mcp_orch_project.ts"
role = "PORT"
site_id = "mcp_orch_project"
human_audit = "PENDING"

[identity.cka_binding]
domain = "mcp"
aggregate = "orch"
action = "project"

[[allowed_imports]]
target = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_conn_mcp_orchestrator"
reason = "Inert SSOT reference via ssot_conn_mcp_orchestrator."

[[allowed_imports]]
target = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_conn_mcp_orchestrator"
reason = "Inert SSOT reference via ssot_conn_mcp_orchestrator."

[[allowed_imports]]
target = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_conn_mcp_orchestrator"
reason = "Inert SSOT reference via ssot_conn_mcp_orchestrator."

[[interfaces]]
symbol = "ProposeStoryCall"
inputs = []
outputs = ["ProposeStoryCall"]
intent = "Forward StoryCall to @P_orchestrator."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "ProposeStoryReply"
inputs = []
outputs = ["ProposeStoryReply"]
intent = "Forward StoryReply to @P_orchestrator."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "ListScenariosCall"
inputs = []
outputs = ["ListScenariosCall"]
intent = "Forward nariosCall to @P_orchestrator."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "ListScenariosReply"
inputs = []
outputs = ["ListScenariosReply"]
intent = "Forward nariosReply to @P_orchestrator."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "WireCall"
inputs = []
outputs = ["WireCall"]
intent = "Inert declaration WireCall."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "WireReply"
inputs = []
outputs = ["WireReply"]
intent = "Forward ly to @P_orchestrator."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "ResolveScenariosCall"
inputs = []
outputs = ["ResolveScenariosCall"]
intent = "Inert wire alias of ResolvePageScenariosCall."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "ResolveScenariosReply"
inputs = []
outputs = ["ResolveScenariosReply"]
intent = "Inert wire alias of ResolvePageScenariosResult."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "RecordExternalRoundCall"
inputs = []
outputs = ["RecordExternalRoundCall"]
intent = "Inert wire alias of RecordRoundCall."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "RecordExternalRoundReply"
inputs = []
outputs = ["RecordExternalRoundReply"]
intent = "Inert wire alias of RecordRoundResult."
requires = []
ensures = []
invariant = []

[algorithm]
strategy = "DECLARATIVE_DATA_ONLY"
time_complexity = "NOT_APPLICABLE"
space_complexity = "O(1)"

[memory_and_effects]
memory_policy = "NONE"
ownership_model = "SHARED_IMMUTABLE"
global_state = "FORBIDDEN"
mutation = "PURE"
ambient_io = []
banned_ast = ["SHARED_MUTABLE_GLOBAL", "BEHAVIORAL_FUNCTION_BODY", "AMBIENT_IO_CALL", "STDOUT_WRITE"]

[failure_mode]
mode = "NOEXCEPT_TOTAL"
error_domain = "NONE"
