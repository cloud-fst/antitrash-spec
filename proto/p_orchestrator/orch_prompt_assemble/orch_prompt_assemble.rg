[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "orch_prompt_assemble.ts"
role = "DOMAIN_CORE"
site_id = "orch_prompt_assemble"
human_audit = "PENDING"

[identity.cka_binding]
domain = "orch"
aggregate = "prompt"
action = "assemble"

[[allowed_imports]]
target = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_orchestrator"
reason = "Read-only inert declarations from ssot_axiom_schema."

[[allowed_imports]]
target = "impl/p_ssot/ssot_loop_skill/ssot_loop_skill.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_orchestrator"
reason = "Read-only inert declarations from ssot_loop_skill."

[[allowed_imports]]
target = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_orchestrator"
reason = "Read-only inert Scenario declaration for five-element Critic formatting."

[[allowed_imports]]
target = "impl/p_orchestrator/orch_pipeline_port/orch_pipeline_port.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_orch_prompt_assemble_to_orch_pipeline_port"
reason = "Intra-plane use of orch_pipeline_port."

[[interfaces]]
symbol = "PromptError"
inputs = []
outputs = ["PromptError"]
intent = "Public surface PromptError of orch_prompt_assemble."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "assemblePrompt"
inputs = ["pack: LoopSkillPack", "role: LoopRole", "context: PromptContext"]
outputs = ["AssembledPrompt"]
intent = "Fill the role template from the pack."
requires = []
ensures = []
invariant = []

[algorithm]
strategy = "LINEAR_SCAN"
time_complexity = "O(n)"
space_complexity = "O(n)"

[memory_and_effects]
memory_policy = "HEAP_ALLOWED"
ownership_model = "VALUE_COPY"
global_state = "FORBIDDEN"
mutation = "LOCAL_EPHEMERAL"
ambient_io = []
banned_ast = ["SHARED_MUTABLE_GLOBAL", "AMBIENT_IO_CALL", "STDOUT_WRITE"]

[failure_mode]
mode = "THROW_TYPED_ERROR"
error_domain = "PromptError"
