[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "spec_plane_compose.ts"
role = "ADAPTER"
site_id = "spec_plane_compose"
human_audit = "PENDING"

[identity.cka_binding]
domain = "spec"
aggregate = "plane"
action = "compose"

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
target = "impl/p_ssot/ssot_rule_catalog/ssot_rule_catalog.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_spec_core"
reason = "Read-only inert declarations from ssot_rule_catalog."

[[allowed_imports]]
target = "impl/p_spec_core/spec_axiom_validate/spec_axiom_validate.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_spec_plane_compose_to_spec_axiom_validate"
reason = "Intra-plane use of spec_axiom_validate."

[[allowed_imports]]
target = "impl/p_spec_core/spec_diff_compute/spec_diff_compute.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_spec_plane_compose_to_spec_diff_compute"
reason = "Intra-plane use of spec_diff_compute."

[[allowed_imports]]
target = "impl/p_spec_core/spec_pack_iam/spec_pack_iam.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_spec_plane_compose_to_spec_pack_iam"
reason = "Intra-plane use of spec_pack_iam."

[[allowed_imports]]
target = "impl/p_spec_core/spec_pack_port/spec_pack_port.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_spec_plane_compose_to_spec_pack_port"
reason = "Intra-plane use of spec_pack_port."

[[allowed_imports]]
target = "impl/p_spec_core/spec_schema_bind/spec_schema_bind.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_spec_plane_compose_to_spec_schema_bind"
reason = "Intra-plane use of spec_schema_bind."

[[allowed_imports]]
target = "impl/p_spec_core/spec_store_read/spec_store_read.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_spec_plane_compose_to_spec_store_read"
reason = "Intra-plane use of spec_store_read."

[[allowed_imports]]
target = "impl/p_spec_core/spec_store_write/spec_store_write.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_spec_plane_compose_to_spec_store_write"
reason = "Intra-plane use of spec_store_write."

[[allowed_imports]]
target = "impl/p_spec_core/spec_wireframe_compile/spec_wireframe_compile.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_spec_plane_compose_to_spec_wireframe_compile"
reason = "Intra-plane use of spec_wireframe_compile."

[[allowed_imports]]
target = "node:crypto"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "External library node:crypto."

[[interfaces]]
symbol = "validateSpec"
inputs = ["spec: JsonValue", "domainPacks: readonly string[]"]
outputs = ["ValidationResult"]
intent = "validateSpec(spec, domainPacks) with the registered packs."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "getAxiomCatalog"
inputs = []
outputs = ["AxiomCatalog"]
intent = "Public surface getAxiomCatalog of spec_plane_compose."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "getPage"
inputs = ["ref: PageRef"]
outputs = ["ReadResult"]
intent = "Public surface getPage of spec_plane_compose."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "getPageList"
inputs = ["storeDir: string"]
outputs = ["ListResult"]
intent = "Public surface getPageList of spec_plane_compose."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "saveCandidate"
inputs = ["input: CandidateInput"]
outputs = ["SaveResult"]
intent = "Public surface saveCandidate of spec_plane_compose."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "renderWireframe"
inputs = ["call: RenderCall"]
outputs = ["RenderResult"]
intent = "Public surface renderWireframe of spec_plane_compose."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "commitVersion"
inputs = ["call: CommitCall"]
outputs = ["CommitResult"]
intent = "Public surface commitVersion of spec_plane_compose."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "diffSpecs"
inputs = ["call: DiffCall"]
outputs = ["SpecDiff"]
intent = "Public surface diffSpecs of spec_plane_compose."
requires = []
ensures = []
invariant = []

[algorithm]
strategy = "DELEGATE_FORWARD"
time_complexity = "O(n)"
space_complexity = "O(n)"

[memory_and_effects]
memory_policy = "HEAP_ALLOWED"
ownership_model = "VALUE_COPY"
global_state = "FORBIDDEN"
mutation = "LOCAL_EPHEMERAL"
ambient_io = []
banned_ast = ["SHARED_MUTABLE_GLOBAL", "STDOUT_WRITE"]

[failure_mode]
mode = "RETURN_STATUS"
error_domain = "Failure"
