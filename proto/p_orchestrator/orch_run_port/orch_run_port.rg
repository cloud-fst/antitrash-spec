[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "orch_run_port.ts"
role = "PORT"
site_id = "orch_run_port"
human_audit = "PENDING"

[identity.cka_binding]
domain = "orch"
aggregate = "run"
action = "port"

[[allowed_imports]]
target = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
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
target = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_orchestrator"
reason = "Inert SSOT reference via ssot_orchestrator."

[[interfaces]]
symbol = "RoundCompleteEvent"
inputs = []
outputs = ["RoundCompleteEvent"]
intent = "Per-round snapshot and checkpoint callback payload."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "PipelineResumeState"
inputs = []
outputs = ["PipelineResumeState"]
intent = "Optional initial state to resume runPipeline from a prior checkpoint."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "PipelineRunOptions"
inputs = []
outputs = ["PipelineRunOptions"]
intent = "Optional round hook, resume cursor, and budget ceiling for runPipeline."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "WriteRoundSnapshot"
inputs = ["previewDir: string", "snapshot: RoundSnapshot"]
outputs = ["void"]
intent = "Atomically write round_<n>.json and manifest.json."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "RunStore"
inputs = []
outputs = ["RunStore"]
intent = "Closed store interface for persisted RunStateRecord files."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "RunDispatcher"
inputs = []
outputs = ["RunDispatcher"]
intent = "Closed dispatcher interface for startRun, getRun, resumeRun, proposeStory, and recordExternalRound."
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
