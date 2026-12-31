[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "handoff_gate_port.ts"
role = "PORT"
site_id = "handoff_gate_port"
human_audit = "PENDING"

[identity.cka_binding]
domain = "handoff"
aggregate = "gate"
action = "port"

[[allowed_imports]]
target = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_handoff_gate"
reason = "Inert LivingSpec type."

[[allowed_imports]]
target = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_handoff_gate"
reason = "Inert design schema types."

[[allowed_imports]]
target = "impl/p_ssot/ssot_handoff_contract/ssot_handoff_contract.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_handoff_gate"
reason = "Inert join and handoff contract types."

[[interfaces]]
symbol = "JoinVerifyInput"
inputs = []
outputs = ["JoinVerifyInput"]
intent = "Assembled Line A and Line B artifacts passed to verifyJoin."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "HandoffStore"
inputs = []
outputs = ["HandoffStore"]
intent = "Closed filesystem store for var/handoff/ join records and bundles."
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
