[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "ssot_handoff_contract.ts"
role = "PORT"
site_id = "ssot_handoff_contract"
human_audit = "PENDING"

[identity.cka_binding]
domain = "ssot"
aggregate = "handoff"
action = "contract"

[[allowed_imports]]
target = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_ssot_handoff_contract_to_ssot_axiom_schema"
reason = "Inert LivingSpec type."

[[allowed_imports]]
target = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_ssot_handoff_contract_to_ssot_design_schema"
reason = "Inert design schema types."

[[allowed_imports]]
target = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_ssot_handoff_contract_to_ssot_mcp_contract"
reason = "Inert Failure type."

[[interfaces]]
symbol = "JOIN_VIOLATION_CODES"
inputs = []
outputs = ["JOIN_VIOLATION_CODES"]
intent = "Closed cross-track join violation codes."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "JoinViolationCode"
inputs = []
outputs = ["JoinViolationCode"]
intent = "Union over JOIN_VIOLATION_CODES."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "JoinViolation"
inputs = []
outputs = ["JoinViolation"]
intent = "Single cross-track join violation."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "JoinVerifyCall"
inputs = []
outputs = ["JoinVerifyCall"]
intent = "Input payload for handoff_verify_join."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "JoinArtifactHashes"
inputs = []
outputs = ["JoinArtifactHashes"]
intent = "SHA-256 digests of joined artifacts."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "JoinVerifyRecord"
inputs = []
outputs = ["JoinVerifyRecord"]
intent = "Persisted verified join record."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "JoinVerifyResult"
inputs = []
outputs = ["JoinVerifyResult"]
intent = "Pass or fail verdict of handoff_verify_join."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "FrontendHandoffBundle"
inputs = []
outputs = ["FrontendHandoffBundle"]
intent = "Sealed read-only handoff bundle contract."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "HandoffReadCall"
inputs = []
outputs = ["HandoffReadCall"]
intent = "Input payload for reading a sealed handoff bundle."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "HandoffReadResult"
inputs = []
outputs = ["HandoffReadResult"]
intent = "Result union for spec://handoff/{page_id}/{version}."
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
banned_ast = ["SHARED_MUTABLE_GLOBAL", "STATIC_MUTABLE_STORAGE", "BEHAVIORAL_FUNCTION_BODY", "SINGLETON_REGISTRY", "AMBIENT_IO_CALL"]

[failure_mode]
mode = "NOEXCEPT_TOTAL"
error_domain = "NONE"
