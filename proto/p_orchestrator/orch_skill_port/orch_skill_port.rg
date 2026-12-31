[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "orch_skill_port.ts"
role = "PORT"
site_id = "orch_skill_port"
human_audit = "PENDING"

[identity.cka_binding]
domain = "orch"
aggregate = "skill"
action = "port"

[[allowed_imports]]
target = "impl/p_ssot/ssot_loop_skill/ssot_loop_skill.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_orchestrator"
reason = "Read-only inert declarations from ssot_loop_skill."

[[interfaces]]
symbol = "SkillPack"
inputs = []
outputs = ["SkillPack"]
intent = "Declaration SkillPack of orch_skill_port."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "LoadLoopSkillPack"
inputs = []
outputs = ["LoopSkillPack"]
intent = "loadLoopSkillPack() -> LoopSkillPack."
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
