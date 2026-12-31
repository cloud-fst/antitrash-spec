[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "orch_pipeline_run.ts"
role = "DOMAIN_CORE"
site_id = "orch_pipeline_run"
human_audit = "PENDING"

[identity.cka_binding]
domain = "orch"
aggregate = "pipeline"
action = "run"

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
target = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_orchestrator"
reason = "Inert SSOT reference via ssot_orchestrator."

[[allowed_imports]]
target = "impl/p_orchestrator/orch_pipeline_port/orch_pipeline_port.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_orch_pipeline_run_to_orch_pipeline_port"
reason = "Intra-plane PORT edge edge_orch_pipeline_run_to_orch_pipeline_port."

[[allowed_imports]]
target = "impl/p_orchestrator/orch_run_port/orch_run_port.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_orch_pipeline_run_to_orch_run_port"
reason = "Intra-plane PORT edge edge_orch_pipeline_run_to_orch_run_port."

[[allowed_imports]]
target = "impl/p_orchestrator/orch_skill_port/orch_skill_port.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_orch_pipeline_run_to_orch_skill_port"
reason = "Intra-plane PORT edge edge_orch_pipeline_run_to_orch_skill_port."

[[allowed_imports]]
target = "zod"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "External package zod."

[[interfaces]]
symbol = "extractPageTraits"
inputs = ["baseSpec: LivingSpec | null", "draft: JsonValue"]
outputs = ["PageTraits"]
intent = "Deterministically derive nine-boolean PageTraits with the zero-signal read-only safeguard."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "extractHotspotZones"
inputs = ["violations: readonly Violation[]", "gaps: readonly FlowGap[]"]
outputs = ["readonly string[]"]
intent = "Deterministically extract sorted unique hotspot zone and axiom tags from prior round feedback."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "runPipeline"
inputs = ["request: ProposeCall", "deps: PipelineDeps"]
outputs = ["Promise<ProposeResult>"]
intent = "Run the bounded adversarial loop."
requires = []
ensures = []
invariant = []

[algorithm]
strategy = "BOUNDED_ITERATION"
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
mode = "RETURN_STATUS"
error_domain = "ProposeResult"
