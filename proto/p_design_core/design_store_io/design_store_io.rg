[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "design_store_io.ts"
role = "ADAPTER"
site_id = "design_store_io"
human_audit = "PENDING"

[identity.cka_binding]
domain = "design"
aggregate = "store"
action = "io"

[[allowed_imports]]
target = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_design_core"
reason = "Inert design artifact record types."

[[allowed_imports]]
target = "impl/p_design_core/design_core_port/design_core_port.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_design_store_io_to_design_core_port"
reason = "Intra-plane use of design_core_port."

[[allowed_imports]]
target = "node:fs"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Atomic filesystem persistence for var/design/."

[[allowed_imports]]
target = "node:path"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Path joining."

[[interfaces]]
symbol = "DesignStoreError"
inputs = []
outputs = ["DesignStoreError"]
intent = "Typed error for invalid artifact IDs or design store I/O errors."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "assertSafeDesignId"
inputs = ["id: string", "field: string"]
outputs = ["string"]
intent = "Strict path-traversal guard rejecting .., /, backslash, and non-matching IDs."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "createDesignStore"
inputs = []
outputs = ["DesignStore"]
intent = "Create atomic filesystem store under design_dir."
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
error_domain = "DesignStoreError"
