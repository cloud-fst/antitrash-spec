[identity]
schema_version = "2.0"
schema_type = "PRG"
prg_kind = "PLANE_PRG"
plane_class = "CONNECTOR"
law_rank = 10
plane_id = "@P_conn_orchestrator_llm_gateway"
state = "DRAFT"
human_audit = "PENDING"
parent_cka = "NONE"

[identity.cka_binding]
domain = "conn"
aggregate = "orch"
action = "gateway"

[layout]
proto_dir = "proto/connectors/p_conn_orchestrator_llm_gateway"
impl_dir = "impl/connectors/p_conn_orchestrator_llm_gateway"
test_dir = "test/connectors/p_conn_orchestrator_llm_gateway"

[contract_syntax_profile]
core_non_derogation = true

[contract_syntax_profile.prg_profile]
node_kind = "PLANE_PRG"
architectural_pattern = "ports_and_adapters"
allowed_roles = ["PORT", "DOMAIN_CORE"]

[contract_syntax_profile.rg_profile.predicates]
hoare_mode = "OPTIONAL"
algorithm_bounds = "REQUIRED"
banned_ast_policy = "REQUIRED"

[contract_syntax_profile.rg_profile.rg_vocabulary.extensions]
strategy_tokens = []
banned_ast_categories = ["STDOUT_WRITE"]
memory_policy_tokens = []
ownership_model_tokens = []
failure_mode_subset = []

[contract_syntax_profile.rg_profile.rg_vocabulary.host_ast_map]
STDOUT_WRITE = ["console.log", "console.info", "console.debug", "process.stdout.write"]
SHARED_MUTABLE_GLOBAL = ["module-level let", "module-level var"]

[contract_syntax_profile.trg_profile.trg_vocabulary.extensions]
mechanism_tokens = ["type_reference"]
bond_id_tokens = []
callee_site_tokens = []

[contract_syntax_profile.trg_profile.trg_vocabulary.column_map]

[naming_law]
impl_leaf_pattern = "<stem>.ts"
export_spelling = "camelCase | PascalCase | UPPER_SNAKE_CASE"
host_manifests = []
atomic_asset_roots = []

[ast_binding]
port_dto_check = "STRICT"
host_rules = ["PORT sites export type aliases only", "Inert DTOs use readonly fields"]

[capability_whitelist]
allowed_ambient_io = []

[domain_invariants]
rules = ["Pure forwarding only", "No owned state and no direct I/O"]

[test_projection]
draft_test_rw = true
acceptance_gate = "OPTIONAL"
notes = ["bun test runs plane-local <stem>.test.ts mirrors"]

[draft_fill_notes]
notes = []

[[sites]]
role = "PORT"
impl_file = "orch_gateway_project.ts"
interface_file = "NONE"
rg_file = "proto/connectors/p_conn_orchestrator_llm_gateway/orch_gateway_project/orch_gateway_project.rg"
trg_file = "proto/connectors/p_conn_orchestrator_llm_gateway/orch_gateway_project/orch_gateway_project.trg"
topo_subdir = "NONE"
intent = "Wire projection shapes from @P_orchestrator to @P_llm_gateway."

[sites.cka_binding]
domain = "orch"
aggregate = "gateway"
action = "project"

[[sites]]
role = "DOMAIN_CORE"
impl_file = "orch_gateway_forward.ts"
interface_file = "NONE"
rg_file = "proto/connectors/p_conn_orchestrator_llm_gateway/orch_gateway_forward/orch_gateway_forward.rg"
trg_file = "proto/connectors/p_conn_orchestrator_llm_gateway/orch_gateway_forward/orch_gateway_forward.trg"
topo_subdir = "NONE"
intent = "Forward calls from @P_orchestrator to @P_llm_gateway."

[sites.cka_binding]
domain = "orch"
aggregate = "gateway"
action = "forward"

[[intra_plane_edges]]
edge_id = "edge_orch_gateway_forward_to_orch_gateway_project"
edge_kind = "PORT"
from_cka = "orch.gateway.forward"
to_cka = "orch.gateway.project"
intent = "orch_gateway_forward uses orch_gateway_project"
