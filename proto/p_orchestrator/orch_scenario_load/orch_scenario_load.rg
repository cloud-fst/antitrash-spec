[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "orch_scenario_load.ts"
role = "ADAPTER"
site_id = "orch_scenario_load"
human_audit = "PENDING"

[identity.cka_binding]
domain = "orch"
aggregate = "scenario"
action = "load"

[[allowed_imports]]
target = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_orchestrator"
reason = "Inert SSOT reference via ssot_orchestrator."

[[allowed_imports]]
target = "impl/p_orchestrator/orch_scenario_port/orch_scenario_port.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_orch_scenario_load_to_orch_scenario_port"
reason = "Intra-plane PORT edge edge_orch_scenario_load_to_orch_scenario_port."

[[allowed_imports]]
target = "impl/p_orchestrator/orch_scenario_compose/orch_scenario_compose.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_orch_scenario_load_to_orch_scenario_compose"
reason = "Intra-plane PORT edge edge_orch_scenario_load_to_orch_scenario_compose."

[[allowed_imports]]
target = "impl/p_orchestrator/orch_scenario_load/baymard.json"
source_kind = "SAME_PLANE_HOST_DATA"
bond_id = "edge_orch_scenario_load_to_orch_scenario_port"
reason = "Sole owner of closed-schema data baymard.json."

[[allowed_imports]]
target = "impl/p_orchestrator/orch_scenario_load/carbon.json"
source_kind = "SAME_PLANE_HOST_DATA"
bond_id = "edge_orch_scenario_load_to_orch_scenario_port"
reason = "Sole owner of closed-schema data carbon.json."

[[allowed_imports]]
target = "impl/p_orchestrator/orch_scenario_load/combinatorial.json"
source_kind = "SAME_PLANE_HOST_DATA"
bond_id = "edge_orch_scenario_load_to_orch_scenario_port"
reason = "Sole owner of closed-schema data combinatorial.json."

[[allowed_imports]]
target = "impl/p_orchestrator/orch_scenario_load/nng.json"
source_kind = "SAME_PLANE_HOST_DATA"
bond_id = "edge_orch_scenario_load_to_orch_scenario_port"
reason = "Sole owner of closed-schema data nng.json."

[[allowed_imports]]
target = "impl/p_orchestrator/orch_scenario_load/walkthrough.json"
source_kind = "SAME_PLANE_HOST_DATA"
bond_id = "edge_orch_scenario_load_to_orch_scenario_port"
reason = "Sole owner of closed-schema data walkthrough.json."

[[interfaces]]
symbol = "ScenarioError"
inputs = []
outputs = ["ScenarioError"]
intent = "Public surface ScenarioError of orch_scenario_load."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "resolveScenarios"
inputs = ["query: ScenarioQuery"]
outputs = ["readonly Scenario[]"]
intent = "Resolve scenarios for a query."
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
error_domain = "ScenarioError"
