[identity]
schema_version = "2.0"
schema_type = "PRG"
prg_kind = "PLANE_PRG"
plane_class = "SSOT"
law_rank = 10
plane_id = "@P_ssot"
state = "DRAFT"
human_audit = "PENDING"
parent_cka = "NONE"

[identity.cka_binding]
domain = "ssot"
aggregate = "types"
action = "plane"

[layout]
proto_dir = "proto/p_ssot"
impl_dir = "impl/p_ssot"
test_dir = "test/p_ssot"

[contract_syntax_profile]
core_non_derogation = true

[contract_syntax_profile.prg_profile]
node_kind = "PLANE_PRG"
architectural_pattern = "ports_and_adapters"
allowed_roles = ["PORT"]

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
rules = ["Holds only first-order, arrow-free, deeply immutable declarations", "Imports no other plane", "Zod schemas and I/O are forbidden"]

[test_projection]
draft_test_rw = true
acceptance_gate = "OPTIONAL"
notes = ["bun test runs plane-local <stem>.test.ts mirrors"]

[draft_fill_notes]
notes = []

[[sites]]
role = "PORT"
impl_file = "ssot_axiom_schema.ts"
interface_file = "NONE"
rg_file = "proto/p_ssot/ssot_axiom_schema/ssot_axiom_schema.rg"
trg_file = "proto/p_ssot/ssot_axiom_schema/ssot_axiom_schema.trg"
topo_subdir = "NONE"
intent = "Five orthogonal axiom spec shapes and the JSON value shape."

[sites.cka_binding]
domain = "ssot"
aggregate = "axiom"
action = "schema"

[[sites]]
role = "PORT"
impl_file = "ssot_rule_catalog.ts"
interface_file = "NONE"
rg_file = "proto/p_ssot/ssot_rule_catalog/ssot_rule_catalog.rg"
trg_file = "proto/p_ssot/ssot_rule_catalog/ssot_rule_catalog.trg"
topo_subdir = "NONE"
intent = "Core axiom catalog, domain pack catalog, and validation result shapes."

[sites.cka_binding]
domain = "ssot"
aggregate = "rule"
action = "catalog"

[[sites]]
role = "PORT"
impl_file = "ssot_invoke_contract.ts"
interface_file = "NONE"
rg_file = "proto/p_ssot/ssot_invoke_contract/ssot_invoke_contract.rg"
trg_file = "proto/p_ssot/ssot_invoke_contract/ssot_invoke_contract.trg"
topo_subdir = "NONE"
intent = "Structured model invocation request and result shapes."

[sites.cka_binding]
domain = "ssot"
aggregate = "invoke"
action = "contract"

[[sites]]
role = "PORT"
impl_file = "ssot_loop_skill.ts"
interface_file = "NONE"
rg_file = "proto/p_ssot/ssot_loop_skill/ssot_loop_skill.rg"
trg_file = "proto/p_ssot/ssot_loop_skill/ssot_loop_skill.trg"
topo_subdir = "NONE"
intent = "LoopSkillPack shape with role prompts, rubric, and convergence conditions."

[sites.cka_binding]
domain = "ssot"
aggregate = "loop"
action = "skill"

[[sites]]
role = "PORT"
impl_file = "ssot_scenario_query.ts"
interface_file = "NONE"
rg_file = "proto/p_ssot/ssot_scenario_query/ssot_scenario_query.rg"
trg_file = "proto/p_ssot/ssot_scenario_query/ssot_scenario_query.trg"
topo_subdir = "NONE"
intent = "Inert PageTraits, ScenarioQuery, five-element Scenario, and CombinatorialMatrix shapes."

[sites.cka_binding]
domain = "ssot"
aggregate = "scenario"
action = "query"

[[sites]]
role = "PORT"
impl_file = "ssot_mcp_contract.ts"
interface_file = "NONE"
rg_file = "proto/p_ssot/ssot_mcp_contract/ssot_mcp_contract.rg"
trg_file = "proto/p_ssot/ssot_mcp_contract/ssot_mcp_contract.trg"
topo_subdir = "NONE"
intent = "MCP and cross-plane request and result shapes, including reference_artifacts."

[sites.cka_binding]
domain = "ssot"
aggregate = "mcp"
action = "contract"

[[sites]]
role = "PORT"
impl_file = "ssot_design_schema.ts"
interface_file = "NONE"
rg_file = "proto/p_ssot/ssot_design_schema/ssot_design_schema.rg"
trg_file = "proto/p_ssot/ssot_design_schema/ssot_design_schema.trg"
topo_subdir = "NONE"
intent = "Inert Phase I Line B visual algebra, layout grid, CSS bundle manifest, and MaterialKit shapes."

[sites.cka_binding]
domain = "ssot"
aggregate = "design"
action = "schema"

[[sites]]
role = "PORT"
impl_file = "ssot_run_state.ts"
interface_file = "NONE"
rg_file = "proto/p_ssot/ssot_run_state/ssot_run_state.rg"
trg_file = "proto/p_ssot/ssot_run_state/ssot_run_state.trg"
topo_subdir = "NONE"
intent = "Inert persistent run FSM, checkpoint, zombie-takeover, budget cap, and round snapshot shapes."

[sites.cka_binding]
domain = "ssot"
aggregate = "run"
action = "state"

[[sites]]
role = "PORT"
impl_file = "ssot_handoff_contract.ts"
interface_file = "NONE"
rg_file = "proto/p_ssot/ssot_handoff_contract/ssot_handoff_contract.rg"
trg_file = "proto/p_ssot/ssot_handoff_contract/ssot_handoff_contract.trg"
topo_subdir = "NONE"
intent = "Inert cross-track join verification and FrontendHandoffBundle shapes."

[sites.cka_binding]
domain = "ssot"
aggregate = "handoff"
action = "contract"

[[intra_plane_edges]]
edge_id = "edge_ssot_invoke_contract_to_ssot_axiom_schema"
edge_kind = "PORT"
from_cka = "ssot.invoke.contract"
to_cka = "ssot.axiom.schema"
intent = "ssot_invoke_contract uses ssot_axiom_schema"

[[intra_plane_edges]]
edge_id = "edge_ssot_loop_skill_to_ssot_invoke_contract"
edge_kind = "PORT"
from_cka = "ssot.loop.skill"
to_cka = "ssot.invoke.contract"
intent = "ssot_loop_skill uses ssot_invoke_contract"

[[intra_plane_edges]]
edge_id = "edge_ssot_loop_skill_to_ssot_scenario_query"
edge_kind = "PORT"
from_cka = "ssot.loop.skill"
to_cka = "ssot.scenario.query"
intent = "ssot_loop_skill uses ssot_scenario_query"

[[intra_plane_edges]]
edge_id = "edge_ssot_mcp_contract_to_ssot_axiom_schema"
edge_kind = "PORT"
from_cka = "ssot.mcp.contract"
to_cka = "ssot.axiom.schema"
intent = "ssot_mcp_contract uses ssot_axiom_schema"

[[intra_plane_edges]]
edge_id = "edge_ssot_mcp_contract_to_ssot_invoke_contract"
edge_kind = "PORT"
from_cka = "ssot.mcp.contract"
to_cka = "ssot.invoke.contract"
intent = "ssot_mcp_contract uses ssot_invoke_contract"

[[intra_plane_edges]]
edge_id = "edge_ssot_mcp_contract_to_ssot_rule_catalog"
edge_kind = "PORT"
from_cka = "ssot.mcp.contract"
to_cka = "ssot.rule.catalog"
intent = "ssot_mcp_contract uses ssot_rule_catalog"

[[intra_plane_edges]]
edge_id = "edge_ssot_mcp_contract_to_ssot_scenario_query"
edge_kind = "PORT"
from_cka = "ssot.mcp.contract"
to_cka = "ssot.scenario.query"
intent = "ssot_mcp_contract uses ssot_scenario_query"

[[intra_plane_edges]]
edge_id = "edge_ssot_run_state_to_ssot_axiom_schema"
edge_kind = "PORT"
from_cka = "ssot.run.state"
to_cka = "ssot.axiom.schema"
intent = "ssot_run_state uses ssot_axiom_schema"

[[intra_plane_edges]]
edge_id = "edge_ssot_run_state_to_ssot_rule_catalog"
edge_kind = "PORT"
from_cka = "ssot.run.state"
to_cka = "ssot.rule.catalog"
intent = "ssot_run_state uses ssot_rule_catalog"

[[intra_plane_edges]]
edge_id = "edge_ssot_run_state_to_ssot_mcp_contract"
edge_kind = "PORT"
from_cka = "ssot.run.state"
to_cka = "ssot.mcp.contract"
intent = "ssot_run_state uses ssot_mcp_contract"

[[intra_plane_edges]]
edge_id = "edge_ssot_handoff_contract_to_ssot_axiom_schema"
edge_kind = "PORT"
from_cka = "ssot.handoff.contract"
to_cka = "ssot.axiom.schema"
intent = "ssot_handoff_contract uses ssot_axiom_schema"

[[intra_plane_edges]]
edge_id = "edge_ssot_handoff_contract_to_ssot_design_schema"
edge_kind = "PORT"
from_cka = "ssot.handoff.contract"
to_cka = "ssot.design.schema"
intent = "ssot_handoff_contract uses ssot_design_schema"

[[intra_plane_edges]]
edge_id = "edge_ssot_handoff_contract_to_ssot_mcp_contract"
edge_kind = "PORT"
from_cka = "ssot.handoff.contract"
to_cka = "ssot.mcp.contract"
intent = "ssot_handoff_contract uses ssot_mcp_contract"
