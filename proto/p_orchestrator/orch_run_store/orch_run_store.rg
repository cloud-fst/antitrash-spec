[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "orch_run_store.ts"
role = "ADAPTER"
site_id = "orch_run_store"
human_audit = "PENDING"

[identity.cka_binding]
domain = "orch"
aggregate = "run"
action = "store"

[[allowed_imports]]
target = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_orchestrator"
reason = "Inert RunStateRecord type."

[[allowed_imports]]
target = "impl/p_orchestrator/orch_run_port/orch_run_port.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_orch_run_store_to_orch_run_port"
reason = "Intra-plane use of orch_run_port."

[[allowed_imports]]
target = "node:crypto"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Unique run_id generation."

[[allowed_imports]]
target = "node:fs"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Atomic state.json persistence."

[[allowed_imports]]
target = "node:path"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Path joining."

[[interfaces]]
symbol = "RunStoreError"
inputs = []
outputs = ["RunStoreError"]
intent = "Typed error for invalid run_id or run state I/O failures."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "assertSafeRunId"
inputs = ["runId: string"]
outputs = ["string"]
intent = "Validate run_id against strict safe regex preventing traversal."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "mintRunId"
inputs = []
outputs = ["string"]
intent = "Mint a unique lowercase safe run_id."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "createRunStore"
inputs = []
outputs = ["RunStore"]
intent = "Create filesystem-backed atomic RunStore for var/runs/<run_id>/state.json."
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
ambient_io = ["FILESYSTEM", "CLOCK_ENTROPY"]
banned_ast = ["SHARED_MUTABLE_GLOBAL", "STDOUT_WRITE"]

[failure_mode]
mode = "THROW_TYPED_ERROR"
error_domain = "RunStoreError"
