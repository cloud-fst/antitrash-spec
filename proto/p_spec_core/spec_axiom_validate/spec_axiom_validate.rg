[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "spec_axiom_validate.ts"
role = "DOMAIN_CORE"
site_id = "spec_axiom_validate"
human_audit = "PENDING"

[identity.cka_binding]
domain = "spec"
aggregate = "axiom"
action = "validate"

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
target = "impl/p_spec_core/spec_pack_port/spec_pack_port.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_spec_axiom_validate_to_spec_pack_port"
reason = "Intra-plane use of spec_pack_port."

[[allowed_imports]]
target = "impl/p_spec_core/spec_schema_bind/spec_schema_bind.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_spec_axiom_validate_to_spec_schema_bind"
reason = "Intra-plane use of spec_schema_bind."

[[allowed_imports]]
target = "zod"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "External library zod."

[[interfaces]]
symbol = "runJudge"
inputs = ["spec: JsonValue", "domainPacks: readonly string[]", "registry: DomainPackRegistry"]
outputs = ["ValidationResult"]
intent = "Run core axioms, then each requested pack."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "parseSpec"
inputs = ["spec: JsonValue", "registry: DomainPackRegistry"]
outputs = ["ParseResult"]
intent = "Public surface parseSpec of spec_axiom_validate."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "describeAxioms"
inputs = ["registry: DomainPackRegistry"]
outputs = ["AxiomCatalog"]
intent = "Public surface describeAxioms of spec_axiom_validate."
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
mode = "RETURN_STATUS"
error_domain = "ValidationResult"
