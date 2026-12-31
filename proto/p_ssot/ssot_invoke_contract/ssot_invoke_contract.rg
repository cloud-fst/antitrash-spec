[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "ssot_invoke_contract.ts"
role = "PORT"
site_id = "ssot_invoke_contract"
human_audit = "PENDING"

[identity.cka_binding]
domain = "ssot"
aggregate = "invoke"
action = "contract"

[[allowed_imports]]
target = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_ssot_invoke_contract_to_ssot_axiom_schema"
reason = "Intra-plane use of ssot_axiom_schema."

[[interfaces]]
symbol = "LOOP_ROLES"
inputs = []
outputs = ["LOOP_ROLES"]
intent = "Declaration LOOP_ROLES of ssot_invoke_contract."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "LoopRole"
inputs = []
outputs = ["LoopRole"]
intent = "Declaration LoopRole of ssot_invoke_contract."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "TokenUsage"
inputs = []
outputs = ["TokenUsage"]
intent = "Declaration TokenUsage of ssot_invoke_contract."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "RunBudget"
inputs = []
outputs = ["RunBudget"]
intent = "Declaration RunBudget of ssot_invoke_contract."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "InvokeRequest"
inputs = []
outputs = ["InvokeRequest"]
intent = "Inert declaration InvokeRequest."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "GatewayErrorCode"
inputs = []
outputs = ["GatewayErrorCode"]
intent = "Declaration GatewayErrorCode of ssot_invoke_contract."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "InvokeResult"
inputs = []
outputs = ["InvokeResult"]
intent = "Inert declaration InvokeResult."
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
