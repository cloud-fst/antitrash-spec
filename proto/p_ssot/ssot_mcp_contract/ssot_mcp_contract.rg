[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "ssot_mcp_contract.ts"
role = "PORT"
site_id = "ssot_mcp_contract"
human_audit = "PENDING"

[identity.cka_binding]
domain = "ssot"
aggregate = "mcp"
action = "contract"

[[allowed_imports]]
target = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_ssot_mcp_contract_to_ssot_axiom_schema"
reason = "Intra-plane use of ssot_axiom_schema."

[[allowed_imports]]
target = "impl/p_ssot/ssot_invoke_contract/ssot_invoke_contract.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_ssot_mcp_contract_to_ssot_invoke_contract"
reason = "Intra-plane use of ssot_invoke_contract."

[[allowed_imports]]
target = "impl/p_ssot/ssot_rule_catalog/ssot_rule_catalog.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_ssot_mcp_contract_to_ssot_rule_catalog"
reason = "Intra-plane use of ssot_rule_catalog."

[[allowed_imports]]
target = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_ssot_mcp_contract_to_ssot_scenario_query"
reason = "Intra-plane use of ssot_scenario_query."

[[interfaces]]
symbol = "REFERENCE_ARTIFACT_KINDS"
inputs = []
outputs = ["REFERENCE_ARTIFACT_KINDS"]
intent = "Declaration REFERENCE_ARTIFACT_KINDS of ssot_mcp_contract."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "ReferenceArtifactKind"
inputs = []
outputs = ["ReferenceArtifactKind"]
intent = "Declaration ReferenceArtifactKind of ssot_mcp_contract."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "ReferenceArtifact"
inputs = []
outputs = ["ReferenceArtifact"]
intent = "Inert declaration ReferenceArtifact."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "ProposeStoryRequest"
inputs = []
outputs = ["ProposeStoryRequest"]
intent = "Propose request carrying page_id, user_story, max_rounds, and reference_artifacts."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "RuntimePaths"
inputs = []
outputs = ["RuntimePaths"]
intent = "Declaration RuntimePaths of ssot_mcp_contract."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "ProposeCall"
inputs = []
outputs = ["ProposeCall"]
intent = "Declaration ProposeCall of ssot_mcp_contract."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "Failure"
inputs = []
outputs = ["Failure"]
intent = "Declaration Failure of ssot_mcp_contract."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "DiffEntry"
inputs = []
outputs = ["DiffEntry"]
intent = "Declaration DiffEntry of ssot_mcp_contract."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "SpecDiff"
inputs = []
outputs = ["SpecDiff"]
intent = "Declaration SpecDiff of ssot_mcp_contract."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "FlowGap"
inputs = []
outputs = ["FlowGap"]
intent = "Declaration FlowGap of ssot_mcp_contract."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "E2eScenario"
inputs = []
outputs = ["E2eScenario"]
intent = "Declaration E2eScenario of ssot_mcp_contract."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "RoundAudit"
inputs = []
outputs = ["RoundAudit"]
intent = "Declaration RoundAudit of ssot_mcp_contract."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "PageRef"
inputs = []
outputs = ["PageRef"]
intent = "Declaration PageRef of ssot_mcp_contract."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "StoredSpec"
inputs = []
outputs = ["StoredSpec"]
intent = "Declaration StoredSpec of ssot_mcp_contract."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "CandidateInput"
inputs = []
outputs = ["CandidateInput"]
intent = "Declaration CandidateInput of ssot_mcp_contract."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "CandidateRecord"
inputs = []
outputs = ["CandidateRecord"]
intent = "Declaration CandidateRecord of ssot_mcp_contract."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "ProposeResult"
inputs = []
outputs = ["ProposeResult"]
intent = "Declaration ProposeResult of ssot_mcp_contract."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "ValidateCall"
inputs = []
outputs = ["ValidateCall"]
intent = "Declaration ValidateCall of ssot_mcp_contract."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "AxiomCatalog"
inputs = []
outputs = ["AxiomCatalog"]
intent = "Declaration AxiomCatalog of ssot_mcp_contract."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "RenderCall"
inputs = []
outputs = ["RenderCall"]
intent = "Declaration RenderCall of ssot_mcp_contract."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "RenderResult"
inputs = []
outputs = ["RenderResult"]
intent = "Declaration RenderResult of ssot_mcp_contract."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "CommitCall"
inputs = []
outputs = ["CommitCall"]
intent = "Declaration CommitCall of ssot_mcp_contract."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "HandoffDiff"
inputs = []
outputs = ["HandoffDiff"]
intent = "Declaration HandoffDiff of ssot_mcp_contract."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "CommitResult"
inputs = []
outputs = ["CommitResult"]
intent = "Declaration CommitResult of ssot_mcp_contract."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "ReadResult"
inputs = []
outputs = ["ReadResult"]
intent = "Declaration ReadResult of ssot_mcp_contract."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "SaveResult"
inputs = []
outputs = ["SaveResult"]
intent = "Declaration SaveResult of ssot_mcp_contract."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "ListResult"
inputs = []
outputs = ["ListResult"]
intent = "Declaration ListResult of ssot_mcp_contract."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "ScenarioListResult"
inputs = []
outputs = ["ScenarioListResult"]
intent = "Declaration ScenarioListResult of ssot_mcp_contract."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "EntryContext"
inputs = []
outputs = ["EntryContext"]
intent = "Declaration EntryContext of ssot_mcp_contract."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "DiffCall"
inputs = []
outputs = ["DiffCall"]
intent = "Tolerant structural diff request over raw JSON specs."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "ResolvePageScenariosCall"
inputs = []
outputs = ["ResolvePageScenariosCall"]
intent = "Page-level scenario resolution request."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "ResolvePageScenariosResult"
inputs = []
outputs = ["ResolvePageScenariosResult"]
intent = "Resolved page traits and bounded scenarios, or a Failure."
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
