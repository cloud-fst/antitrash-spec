[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "ssot_loop_skill.ts"
role = "PORT"
site_id = "ssot_loop_skill"
human_audit = "PENDING"

[identity.cka_binding]
domain = "ssot"
aggregate = "loop"
action = "skill"

[[allowed_imports]]
target = "impl/p_ssot/ssot_invoke_contract/ssot_invoke_contract.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_ssot_loop_skill_to_ssot_invoke_contract"
reason = "Intra-plane use of ssot_invoke_contract."

[[allowed_imports]]
target = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_ssot_loop_skill_to_ssot_scenario_query"
reason = "Intra-plane use of ssot_scenario_query."

[[interfaces]]
symbol = "PROMPT_SLOTS"
inputs = []
outputs = ["PROMPT_SLOTS"]
intent = "Declaration PROMPT_SLOTS of ssot_loop_skill."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "PromptSlot"
inputs = []
outputs = ["PromptSlot"]
intent = "Declaration PromptSlot of ssot_loop_skill."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "RoleSkill"
inputs = []
outputs = ["RoleSkill"]
intent = "Declaration RoleSkill of ssot_loop_skill."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "RubricRow"
inputs = []
outputs = ["RubricRow"]
intent = "Declaration RubricRow of ssot_loop_skill."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "ConvergencePolicy"
inputs = []
outputs = ["ConvergencePolicy"]
intent = "Declaration ConvergencePolicy of ssot_loop_skill."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "LoopSkillPack"
inputs = []
outputs = ["LoopSkillPack"]
intent = "Inert declaration LoopSkillPack."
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
