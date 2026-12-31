[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "orch_skill_load.ts"
role = "ADAPTER"
site_id = "orch_skill_load"
human_audit = "PENDING"

[identity.cka_binding]
domain = "orch"
aggregate = "skill"
action = "load"

[[allowed_imports]]
target = "impl/p_ssot/ssot_invoke_contract/ssot_invoke_contract.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_orchestrator"
reason = "Read-only inert declarations from ssot_invoke_contract."

[[allowed_imports]]
target = "impl/p_ssot/ssot_loop_skill/ssot_loop_skill.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_orchestrator"
reason = "Read-only inert declarations from ssot_loop_skill."

[[allowed_imports]]
target = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_orchestrator"
reason = "Read-only inert declarations from ssot_scenario_query."

[[allowed_imports]]
target = "impl/p_orchestrator/orch_skill_port/orch_skill_port.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_orch_skill_load_to_orch_skill_port"
reason = "Intra-plane use of orch_skill_port."

[[allowed_imports]]
target = "impl/p_orchestrator/orch_skill_load/loop_skill_pack.json"
source_kind = "SAME_PLANE_HOST_DATA"
bond_id = "edge_orch_skill_load_to_orch_skill_port"
reason = "Sole owner of closed-schema data loop_skill_pack.json."

[[allowed_imports]]
target = "zod"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "External library zod."

[[interfaces]]
symbol = "SkillPackError"
inputs = []
outputs = ["SkillPackError"]
intent = "Public surface SkillPackError of orch_skill_load."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "parseLoopSkillPack"
inputs = ["raw: unknown"]
outputs = ["SkillPack"]
intent = "Public surface parseLoopSkillPack of orch_skill_load."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "loadLoopSkillPack"
inputs = []
outputs = ["LoopSkillPack"]
intent = "Load and check the skill pack."
requires = []
ensures = []
invariant = []

[algorithm]
strategy = "STRAIGHT_LINE_PROJECTION"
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
error_domain = "SkillPackError"
