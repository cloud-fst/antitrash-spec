[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "spec_store_read.ts"
role = "ADAPTER"
site_id = "spec_store_read"
human_audit = "PENDING"

[identity.cka_binding]
domain = "spec"
aggregate = "store"
action = "read"

[[allowed_imports]]
target = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_spec_core"
reason = "Read-only inert declarations from ssot_axiom_schema."

[[allowed_imports]]
target = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_spec_core"
reason = "Read-only inert declarations from ssot_mcp_contract."

[[allowed_imports]]
target = "impl/p_spec_core/spec_schema_bind/spec_schema_bind.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_spec_store_read_to_spec_schema_bind"
reason = "Intra-plane use of spec_schema_bind."

[[allowed_imports]]
target = "impl/p_spec_core/spec_store_read/admin_shell_d12.spec.json"
source_kind = "SAME_PLANE_HOST_DATA"
bond_id = "edge_spec_store_read_to_spec_schema_bind"
reason = "Sole owner of closed-schema data admin_shell_d12.spec.json."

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
symbol = "SpecStoreError"
inputs = []
outputs = ["SpecStoreError"]
intent = "Public surface SpecStoreError of spec_store_read."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "storePaths"
inputs = ["storeDir: string", "pageId: string"]
outputs = ["StorePaths"]
intent = "Public surface storePaths of spec_store_read."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "readCommitted"
inputs = ["store_dir: string", "page_id: string"]
outputs = ["StoredSpec | null"]
intent = "Read the committed Living Spec."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "readCandidate"
inputs = ["storeDir: string", "pageId: string"]
outputs = ["CandidateRecord | null"]
intent = "Public surface readCandidate of spec_store_read."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "listPages"
inputs = ["storeDir: string"]
outputs = ["readonly string[]"]
intent = "Public surface listPages of spec_store_read."
requires = []
ensures = []
invariant = []

[algorithm]
strategy = "KEYED_LOOKUP"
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
