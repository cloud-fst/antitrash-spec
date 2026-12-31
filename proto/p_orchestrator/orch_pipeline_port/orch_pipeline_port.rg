[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "orch_pipeline_port.ts"
role = "PORT"
site_id = "orch_pipeline_port"
human_audit = "PENDING"

[identity.cka_binding]
domain = "orch"
aggregate = "pipeline"
action = "port"

[[allowed_imports]]
target = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_orchestrator"
reason = "Inert SSOT reference via ssot_orchestrator."

[[allowed_imports]]
target = "impl/p_ssot/ssot_invoke_contract/ssot_invoke_contract.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_orchestrator"
reason = "Inert SSOT reference via ssot_orchestrator."

[[allowed_imports]]
target = "impl/p_ssot/ssot_loop_skill/ssot_loop_skill.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_orchestrator"
reason = "Inert SSOT reference via ssot_orchestrator."

[[allowed_imports]]
target = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_orchestrator"
reason = "Inert SSOT reference via ssot_orchestrator."

[[allowed_imports]]
target = "impl/p_ssot/ssot_rule_catalog/ssot_rule_catalog.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_orchestrator"
reason = "Inert SSOT reference via ssot_orchestrator."

[[allowed_imports]]
target = "impl/p_orchestrator/orch_scenario_port/orch_scenario_port.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_orch_pipeline_port_to_orch_scenario_port"
reason = "Intra-plane PORT edge edge_orch_pipeline_port_to_orch_scenario_port."

[[allowed_imports]]
target = "impl/p_orchestrator/orch_run_port/orch_run_port.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_orch_pipeline_port_to_orch_run_port"
reason = "Intra-plane PORT edge edge_orch_pipeline_port_to_orch_run_port."

[[allowed_imports]]
target = "impl/p_orchestrator/orch_skill_port/orch_skill_port.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_orch_pipeline_port_to_orch_skill_port"
reason = "Intra-plane PORT edge edge_orch_pipeline_port_to_orch_skill_port."

[[interfaces]]
symbol = "PromptContext"
inputs = []
outputs = ["PromptContext"]
intent = "Declaration PromptContext of orch_pipeline_port."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "AssembledPrompt"
inputs = []
outputs = ["AssembledPrompt"]
intent = "Declaration AssembledPrompt of orch_pipeline_port."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "AssemblePrompt"
inputs = ["pack: SkillPack", "role: LoopRole", "context: PromptContext"]
outputs = ["AssembledPrompt"]
intent = "Declaration AssemblePrompt of orch_pipeline_port."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "Invoke"
inputs = ["request: InvokeRequest"]
outputs = ["Promise<InvokeResult>"]
intent = "Declaration Invoke of orch_pipeline_port."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "Judge"
inputs = ["call: ValidateCall"]
outputs = ["ValidationResult"]
intent = "Declaration Judge of orch_pipeline_port."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "DescribeAxioms"
inputs = []
outputs = ["AxiomCatalog"]
intent = "Declaration DescribeAxioms of orch_pipeline_port."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "ReadPage"
inputs = ["ref: PageRef"]
outputs = ["ReadResult"]
intent = "Declaration ReadPage of orch_pipeline_port."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "SaveCandidate"
inputs = ["input: CandidateInput"]
outputs = ["SaveResult"]
intent = "Declaration SaveCandidate of orch_pipeline_port."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "PipelineDeps"
inputs = []
outputs = ["PipelineDeps"]
intent = "Declaration PipelineDeps of orch_pipeline_port."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "RunPipeline"
inputs = []
outputs = ["RunPipeline"]
intent = "Inert declaration RunPipeline."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "DiffSpecs"
inputs = ["call: DiffCall"]
outputs = ["SpecDiff"]
intent = "Structural diff collaborator."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "DispatcherDeps"
inputs = []
outputs = ["DispatcherDeps"]
intent = "PipelineDeps plus the diff collaborator used by the run dispatcher."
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
