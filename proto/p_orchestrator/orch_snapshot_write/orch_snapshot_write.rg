[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "orch_snapshot_write.ts"
role = "ADAPTER"
site_id = "orch_snapshot_write"
human_audit = "PENDING"

[identity.cka_binding]
domain = "orch"
aggregate = "snapshot"
action = "write"

[[allowed_imports]]
target = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_orchestrator"
reason = "Inert RoundSnapshot and RoundManifest types."

[[allowed_imports]]
target = "impl/p_orchestrator/orch_run_port/orch_run_port.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_orch_snapshot_write_to_orch_run_port"
reason = "Intra-plane use of orch_run_port."

[[allowed_imports]]
target = "node:fs"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Atomic filesystem writes."

[[allowed_imports]]
target = "node:path"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Path joining."

[[allowed_imports]]
target = "node:crypto"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Random temp-file nonce."

[[interfaces]]
symbol = "SnapshotWriteError"
inputs = []
outputs = ["SnapshotWriteError"]
intent = "Typed error for invalid page_id or snapshot I/O failures."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "writeRoundSnapshot"
inputs = ["previewDir: string", "snapshot: RoundSnapshot"]
outputs = ["void"]
intent = "Atomically write round_<n>.json and update manifest.json, which lists rounds of one run_id only."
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
error_domain = "SnapshotWriteError"
