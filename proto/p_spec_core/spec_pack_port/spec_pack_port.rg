[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "spec_pack_port.ts"
role = "PORT"
site_id = "spec_pack_port"
human_audit = "PENDING"

[identity.cka_binding]
domain = "spec"
aggregate = "pack"
action = "port"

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

[[interfaces]]
symbol = "RuleEvaluator"
inputs = ["spec: LivingSpec"]
outputs = ["readonly Violation[]"]
intent = "Declaration RuleEvaluator of spec_pack_port."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "RuleVocabulary"
inputs = []
outputs = ["RuleVocabulary"]
intent = "Declaration RuleVocabulary of spec_pack_port."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "DomainPack"
inputs = []
outputs = ["DomainPack"]
intent = "Inert declaration DomainPack."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "DomainPackRegistry"
inputs = []
outputs = ["DomainPackRegistry"]
intent = "Declaration DomainPackRegistry of spec_pack_port."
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
banned_ast = ["SHARED_MUTABLE_GLOBAL", "BEHAVIORAL_FUNCTION_BODY", "AMBIENT_IO_CALL", "STDOUT_WRITE"]

[failure_mode]
mode = "NOEXCEPT_TOTAL"
error_domain = "NONE"
