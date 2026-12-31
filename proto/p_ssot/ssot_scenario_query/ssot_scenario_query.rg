[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "ssot_scenario_query.ts"
role = "PORT"
site_id = "ssot_scenario_query"
human_audit = "PENDING"

[identity.cka_binding]
domain = "ssot"
aggregate = "scenario"
action = "query"

[[allowed_imports]]
target = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
source_kind = "LOCAL_SITE"
bond_id = "NONE"
reason = "No cross-site import."

[[interfaces]]
symbol = "SCENARIO_CATEGORIES"
inputs = []
outputs = ["SCENARIO_CATEGORIES"]
intent = "Closed five-category scenario catalog."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "ScenarioCategory"
inputs = []
outputs = ["ScenarioCategory"]
intent = "Union of the five closed scenario categories."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "SCENARIO_QUERY_CATEGORIES"
inputs = []
outputs = ["SCENARIO_QUERY_CATEGORIES"]
intent = "Closed query categories including unified all mode."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "ScenarioQueryCategory"
inputs = []
outputs = ["ScenarioQueryCategory"]
intent = "Union of SCENARIO_QUERY_CATEGORIES."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "DEFAULT_MAX_SCENARIOS"
inputs = []
outputs = ["DEFAULT_MAX_SCENARIOS"]
intent = "Default per-round scenario cap (8)."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "HARD_MAX_SCENARIOS"
inputs = []
outputs = ["HARD_MAX_SCENARIOS"]
intent = "Hard upper bound on per-round scenarios (12)."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "PAGE_TRAIT_KEYS"
inputs = []
outputs = ["PAGE_TRAIT_KEYS"]
intent = "Closed list of nine deterministic page trait keys."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "PageTraitKey"
inputs = []
outputs = ["PageTraitKey"]
intent = "Key union over PAGE_TRAIT_KEYS."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "PageTraits"
inputs = []
outputs = ["PageTraits"]
intent = "Nine-boolean structural page fingerprint."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "GAP_KINDS"
inputs = []
outputs = ["GAP_KINDS"]
intent = "Closed four-value flow gap kinds."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "GapKind"
inputs = []
outputs = ["GapKind"]
intent = "Union over GAP_KINDS."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "ScenarioDimensions"
inputs = []
outputs = ["ScenarioDimensions"]
intent = "Three-axis actor/action/chaos filter shape."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "ScenarioAxes"
inputs = []
outputs = ["ScenarioAxes"]
intent = "Four-field axes tuple with guideline_ref."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "ScenarioQuery"
inputs = []
outputs = ["ScenarioQuery"]
intent = "Backward-compatible scenario resolution query with traits, round_index, hotspot_zones, and max_scenarios."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "Scenario"
inputs = []
outputs = ["Scenario"]
intent = "Locked five-element scenario shape."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "FactorItem"
inputs = []
outputs = ["FactorItem"]
intent = "Inert combinatorial factor with trait gates and tags."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "GuidelineLens"
inputs = []
outputs = ["GuidelineLens"]
intent = "Inert guideline lens mapping tags to guideline_ref and hints."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "RedlineRule"
inputs = []
outputs = ["RedlineRule"]
intent = "Inert high-risk redline combination rule."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "CombinatorialMatrix"
inputs = []
outputs = ["CombinatorialMatrix"]
intent = "Inert three-axis factor table, guideline lenses, and redline combinations."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "StaticScenarioEntry"
inputs = []
outputs = ["StaticScenarioEntry"]
intent = "Inert static UX scenario bank entry with trait gates, tags, and zone hints."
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
banned_ast = ["SHARED_MUTABLE_GLOBAL", "STATIC_MUTABLE_STORAGE", "BEHAVIORAL_FUNCTION_BODY", "SINGLETON_REGISTRY", "AMBIENT_IO_CALL"]

[failure_mode]
mode = "NOEXCEPT_TOTAL"
error_domain = "NONE"
