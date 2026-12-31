[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "handoff_join_verify.ts"
role = "DOMAIN_CORE"
site_id = "handoff_join_verify"
human_audit = "PENDING"

[identity.cka_binding]
domain = "handoff"
aggregate = "join"
action = "verify"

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
reason = "Inert JoinVerifyResult and JoinViolation types."

[[allowed_imports]]
target = "impl/p_handoff_gate/handoff_gate_port/handoff_gate_port.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_handoff_join_verify_to_handoff_gate_port"
reason = "Intra-plane use of handoff_gate_port."

[[allowed_imports]]
target = "node:crypto"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Deterministic SHA-256 hashing of joined artifacts."

[[interfaces]]
symbol = "verifyJoin"
inputs = ["input: JoinVerifyInput"]
outputs = ["JoinVerifyResult"]
intent = "Pure data-driven cross-track join verifier over zones, elevation, states, tokens, and optional MaterialKit."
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
mutation = "PURE"
ambient_io = []
banned_ast = ["SHARED_MUTABLE_GLOBAL", "AMBIENT_IO_CALL", "STDOUT_WRITE"]

[failure_mode]
mode = "NOEXCEPT_TOTAL"
error_domain = "NONE"
