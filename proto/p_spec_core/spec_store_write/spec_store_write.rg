[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "spec_store_write.ts"
role = "ADAPTER"
site_id = "spec_store_write"
human_audit = "PENDING"

[identity.cka_binding]
domain = "spec"
aggregate = "store"
action = "write"

[[allowed_imports]]
target = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_spec_core"
reason = "Read-only inert declarations from ssot_mcp_contract."

[[allowed_imports]]
target = "impl/p_spec_core/spec_schema_bind/spec_schema_bind.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_spec_store_write_to_spec_schema_bind"
reason = "Intra-plane use of spec_schema_bind."

[[allowed_imports]]
target = "impl/p_spec_core/spec_store_read/spec_store_read.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_spec_store_write_to_spec_store_read"
reason = "Intra-plane use of spec_store_read."

[[allowed_imports]]
target = "node:fs"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "External library node:fs."

[[allowed_imports]]
target = "node:path"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "External library node:path."

[[interfaces]]
symbol = "writeCandidate"
inputs = ["store_dir: string", "candidate: CandidateRecord"]
outputs = ["void"]
intent = "Persist a candidate record."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "writeVersion"
inputs = ["storeDir: string", "spec: StoredLivingSpec", "handoff: HandoffDiff"]
outputs = ["string"]
intent = "Public surface writeVersion of spec_store_write."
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
error_domain = "SpecStoreError"
