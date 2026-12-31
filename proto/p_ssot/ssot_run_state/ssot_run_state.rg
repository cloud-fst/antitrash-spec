[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "ssot_run_state.ts"
role = "PORT"
site_id = "ssot_run_state"
human_audit = "PENDING"

[identity.cka_binding]
domain = "ssot"
aggregate = "run"
action = "state"

[[allowed_imports]]
target = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_ssot_run_state_to_ssot_axiom_schema"
reason = "Inert JsonValue type."

[[allowed_imports]]
target = "impl/p_ssot/ssot_rule_catalog/ssot_rule_catalog.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_ssot_run_state_to_ssot_rule_catalog"
reason = "Inert Violation type."

[[allowed_imports]]
target = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_ssot_run_state_to_ssot_mcp_contract"
reason = "Inert FlowGap, ProposeStoryRequest, RoundAudit, RuntimePaths types."

[[interfaces]]
symbol = "MAX_RESUMES"
inputs = []
outputs = ["MAX_RESUMES"]
intent = "Hard maximum resume attempts per run (3)."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "DEFAULT_MAX_TOKENS_BUDGET"
inputs = []
outputs = ["DEFAULT_MAX_TOKENS_BUDGET"]
intent = "Default cumulative token budget ceiling per run."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "RUN_MODES"
inputs = []
outputs = ["RUN_MODES"]
intent = "Closed sync/async execution modes."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "RunMode"
inputs = []
outputs = ["RunMode"]
intent = "Union over RUN_MODES."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "RUN_STATUSES"
inputs = []
outputs = ["RUN_STATUSES"]
intent = "Closed FSM run statuses."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "RunStatus"
inputs = []
outputs = ["RunStatus"]
intent = "Union over RUN_STATUSES."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "RUN_STAGES"
inputs = []
outputs = ["RUN_STAGES"]
intent = "Closed Line A FSM stages."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "RunStage"
inputs = []
outputs = ["RunStage"]
intent = "Union over RUN_STAGES."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "RunCheckpoint"
inputs = []
outputs = ["RunCheckpoint"]
intent = "Last completed round checkpoint state."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "RunStateRecord"
inputs = []
outputs = ["RunStateRecord"]
intent = "Persisted var/runs/<run_id>/state.json record with owner_pid, resume_count, and token budget."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "RoundSnapshot"
inputs = []
outputs = ["RoundSnapshot"]
intent = "Per-round snapshot persisted to var/preview/<page_id>/round_<n>.json."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "RoundManifestEntry"
inputs = []
outputs = ["RoundManifestEntry"]
intent = "Index entry inside var/preview/<page_id>/manifest.json."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "RoundManifest"
inputs = []
outputs = ["RoundManifest"]
intent = "Manifest of recorded rounds for one page."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "StartRunCall"
inputs = []
outputs = ["StartRunCall"]
intent = "Input call for flow_propose_story with sync/async mode."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "StartRunResult"
inputs = []
outputs = ["StartRunResult"]
intent = "Result union for flow_propose_story."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "GetRunCall"
inputs = []
outputs = ["GetRunCall"]
intent = "Input call for workflow_get_run."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "ResumeRunCall"
inputs = []
outputs = ["ResumeRunCall"]
intent = "Input call for workflow_resume_run."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "RunStatusResult"
inputs = []
outputs = ["RunStatusResult"]
intent = "Result union for workflow_get_run and workflow_resume_run."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "MAX_CONCURRENT_RUNS"
inputs = []
outputs = ["MAX_CONCURRENT_RUNS"]
intent = "Hard cap on concurrently claimed pages per dispatcher (4)."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "PLAYGROUND_MAX_ROUNDS"
inputs = []
outputs = ["PLAYGROUND_MAX_ROUNDS"]
intent = "Upper bound on rounds for Playground and external runs (5)."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "SAFE_ID_PATTERN"
inputs = []
outputs = ["SAFE_ID_PATTERN"]
intent = "Pattern source for page_id and run_id path segments."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "DRIVER_SOURCES"
inputs = []
outputs = ["DRIVER_SOURCES"]
intent = "Closed set of round drivers."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "DriverSource"
inputs = []
outputs = ["DriverSource"]
intent = "Union over DRIVER_SOURCES."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "PlaygroundRunRequest"
inputs = []
outputs = ["PlaygroundRunRequest"]
intent = "Validated POST /api/playground/runs body."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "RecordRoundRequest"
inputs = []
outputs = ["RecordRoundRequest"]
intent = "One externally driven round."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "RecordRoundCall"
inputs = []
outputs = ["RecordRoundCall"]
intent = "Input call for flow_record_round."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "RecordRoundResult"
inputs = []
outputs = ["RecordRoundResult"]
intent = "Judged round outcome, or a Failure."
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
