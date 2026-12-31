[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "spec_pack_iam.ts"
role = "DOMAIN_CORE"
site_id = "spec_pack_iam"
human_audit = "PENDING"

[identity.cka_binding]
domain = "spec"
aggregate = "pack"
action = "iam"

[[allowed_imports]]
target = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_spec_core"
reason = "Read-only inert declarations from ssot_axiom_schema."

[[allowed_imports]]
target = "impl/p_ssot/ssot_rule_catalog/ssot_rule_catalog.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_spec_core"
reason = "Read-only inert declarations from ssot_rule_catalog."

[[allowed_imports]]
target = "impl/p_spec_core/spec_pack_port/spec_pack_port.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_spec_pack_iam_to_spec_pack_port"
reason = "Intra-plane use of spec_pack_port."

[[interfaces]]
symbol = "IAM_AUTHZ_PACK"
inputs = []
outputs = ["IAM_AUTHZ_PACK"]
intent = "Inert declaration IAM_AUTHZ_PACK."
requires = []
ensures = []
invariant = []

[algorithm]
strategy = "LINEAR_SCAN"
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
mode = "NOEXCEPT_TOTAL"
error_domain = "NONE"
