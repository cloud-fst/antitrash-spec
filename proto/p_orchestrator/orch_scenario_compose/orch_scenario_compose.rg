[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "orch_scenario_compose.ts"
role = "DOMAIN_CORE"
site_id = "orch_scenario_compose"
human_audit = "PENDING"

[identity.cka_binding]
domain = "orch"
aggregate = "scenario"
action = "compose"

[[allowed_imports]]
target = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_orchestrator"
reason = "Read-only inert declarations from ssot_scenario_query."

[[allowed_imports]]
target = "impl/p_orchestrator/orch_scenario_port/orch_scenario_port.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_orch_scenario_compose_to_orch_scenario_port"
reason = "Intra-plane use of orch_scenario_port."

[[interfaces]]
symbol = "ScenarioQueryError"
inputs = []
outputs = ["ScenarioQueryError"]
intent = "Typed error thrown on invalid scenario query inputs."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "composeScenarios"
inputs = ["bank: ScenarioBank", "query: ScenarioQuery"]
outputs = ["ScenarioSet"]
intent = "Pure deterministic four-layer composer with trait pruning, redline pool, pairwise coverage, empty-axis fallback, round rotation, hotspot weighting, and all-mode quota spillover."
requires = []
ensures = []
invariant = []

[algorithm]
strategy = "BOUNDED_ITERATION"
time_complexity = "O(k * n)"
space_complexity = "O(n)"

[memory_and_effects]
memory_policy = "HEAP_ALLOWED"
ownership_model = "VALUE_COPY"
global_state = "FORBIDDEN"
mutation = "PURE"
ambient_io = []
banned_ast = ["SHARED_MUTABLE_GLOBAL", "AMBIENT_IO_CALL", "STDOUT_WRITE"]

[failure_mode]
mode = "THROW_TYPED_ERROR"
error_domain = "ScenarioQueryError"
