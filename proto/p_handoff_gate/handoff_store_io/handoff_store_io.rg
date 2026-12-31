[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "handoff_store_io.ts"
role = "ADAPTER"
site_id = "handoff_store_io"
human_audit = "PENDING"

[identity.cka_binding]
domain = "handoff"
aggregate = "store"
action = "io"

[[allowed_imports]]
target = "impl/p_ssot/ssot_handoff_contract/ssot_handoff_contract.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_handoff_gate"
reason = "Inert JoinVerifyRecord and FrontendHandoffBundle types."

[[allowed_imports]]
target = "impl/p_handoff_gate/handoff_gate_port/handoff_gate_port.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_handoff_store_io_to_handoff_gate_port"
reason = "Intra-plane use of handoff_gate_port."

[[allowed_imports]]
target = "node:fs"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Atomic filesystem persistence for var/handoff/."

[[allowed_imports]]
target = "node:path"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Path joining."

[[interfaces]]
symbol = "HandoffStoreError"
inputs = []
outputs = ["HandoffStoreError"]
intent = "Typed error for invalid handoff IDs or filesystem I/O failures."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "assertSafeHandoffId"
inputs = ["id: string", "field: string"]
outputs = ["string"]
intent = "Strict path-traversal guard rejecting .., /, backslash, and non-matching IDs."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "createHandoffStore"
inputs = []
outputs = ["HandoffStore"]
intent = "Create atomic filesystem store under handoff_dir."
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
error_domain = "HandoffStoreError"
