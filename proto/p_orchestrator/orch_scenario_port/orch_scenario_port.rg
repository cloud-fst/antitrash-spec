[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "orch_scenario_port.ts"
role = "PORT"
site_id = "orch_scenario_port"
human_audit = "PENDING"

[identity.cka_binding]
domain = "orch"
aggregate = "scenario"
action = "port"

[[allowed_imports]]
target = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_orchestrator"
reason = "Read-only inert declarations from ssot_scenario_query."

[[interfaces]]
symbol = "ScenarioSet"
inputs = []
outputs = ["ScenarioSet"]
intent = "Readonly array of resolved five-element Scenarios."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "StaticScenarioCategory"
inputs = []
outputs = ["StaticScenarioCategory"]
intent = "Closed subset of the four static guideline categories."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "StaticScenarioBank"
inputs = []
outputs = ["StaticScenarioBank"]
intent = "Closed map of the four static UX guideline banks."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "ScenarioBank"
inputs = []
outputs = ["ScenarioBank"]
intent = "Closed schema governing all five SAME_PLANE_HOST_DATA scenario manifests."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "ResolveScenarios"
inputs = ["query: ScenarioQuery"]
outputs = ["ScenarioSet"]
intent = "resolveScenarios(query) -> Scenario[]."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "ComposeScenarios"
inputs = ["bank: ScenarioBank", "query: ScenarioQuery"]
outputs = ["ScenarioSet"]
intent = "Pure deterministic four-layer scenario composition over a ScenarioBank."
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
