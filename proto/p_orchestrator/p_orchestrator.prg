[identity]
schema_version = "2.0"
schema_type = "PRG"
prg_kind = "PLANE_PRG"
plane_class = "DOMAIN"
law_rank = 10
plane_id = "@P_orchestrator"
state = "DRAFT"
human_audit = "PENDING"
parent_cka = "NONE"

[identity.cka_binding]
domain = "orch"
aggregate = "loop"
action = "plane"

[layout]
proto_dir = "proto/p_orchestrator"
impl_dir = "impl/p_orchestrator"
test_dir = "test/p_orchestrator"

[contract_syntax_profile]
core_non_derogation = true

[contract_syntax_profile.prg_profile]
node_kind = "PLANE_PRG"
architectural_pattern = "ports_and_adapters"
allowed_roles = ["DOMAIN_CORE", "PORT", "ADAPTER"]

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
host_manifests = ["impl/p_orchestrator/orch_scenario_load/nng.json", "impl/p_orchestrator/orch_scenario_load/baymard.json", "impl/p_orchestrator/orch_scenario_load/carbon.json", "impl/p_orchestrator/orch_scenario_load/walkthrough.json", "impl/p_orchestrator/orch_scenario_load/combinatorial.json", "impl/p_orchestrator/orch_skill_load/loop_skill_pack.json"]
atomic_asset_roots = []

[ast_binding]
port_dto_check = "STRICT"
host_rules = ["PORT sites export type aliases only", "Inert DTOs use readonly fields"]

[capability_whitelist]
allowed_ambient_io = ["FILESYSTEM", "CLOCK_ENTROPY", "HOST_RUNTIME_STATE"]

[domain_invariants]
rules = ["No agent framework dependency", "Role policy comes only from LoopSkillPack", "spec_core and llm_gateway are reached only through connectors", "No console output on stdout"]

[test_projection]
draft_test_rw = true
acceptance_gate = "OPTIONAL"
notes = ["bun test runs plane-local <stem>.test.ts mirrors"]

[draft_fill_notes]
notes = ["Composition adapter wires DOMAIN_CORE collaborators so that Sec. 1.1.1(2) holds"]

[[sites]]
role = "PORT"
impl_file = "orch_pipeline_port.ts"
interface_file = "NONE"
rg_file = "proto/p_orchestrator/orch_pipeline_port/orch_pipeline_port.rg"
trg_file = "proto/p_orchestrator/orch_pipeline_port/orch_pipeline_port.trg"
topo_subdir = "NONE"
intent = "Abstract pipeline port and collaborator signatures."

[sites.cka_binding]
domain = "orch"
aggregate = "pipeline"
action = "port"

[[sites]]
role = "PORT"
impl_file = "orch_scenario_port.ts"
interface_file = "NONE"
rg_file = "proto/p_orchestrator/orch_scenario_port/orch_scenario_port.rg"
trg_file = "proto/p_orchestrator/orch_scenario_port/orch_scenario_port.trg"
topo_subdir = "NONE"
intent = "Scenario resolution port."

[sites.cka_binding]
domain = "orch"
aggregate = "scenario"
action = "port"

[[sites]]
role = "PORT"
impl_file = "orch_skill_port.ts"
interface_file = "NONE"
rg_file = "proto/p_orchestrator/orch_skill_port/orch_skill_port.rg"
trg_file = "proto/p_orchestrator/orch_skill_port/orch_skill_port.trg"
topo_subdir = "NONE"
intent = "Loop skill pack port."

[sites.cka_binding]
domain = "orch"
aggregate = "skill"
action = "port"

[[sites]]
role = "DOMAIN_CORE"
impl_file = "orch_pipeline_run.ts"
interface_file = "NONE"
rg_file = "proto/p_orchestrator/orch_pipeline_run/orch_pipeline_run.rg"
trg_file = "proto/p_orchestrator/orch_pipeline_run/orch_pipeline_run.trg"
topo_subdir = "NONE"
intent = "Bounded five-stage loop driven by LoopSkillPack."

[sites.cka_binding]
domain = "orch"
aggregate = "pipeline"
action = "run"

[[sites]]
role = "DOMAIN_CORE"
impl_file = "orch_prompt_assemble.ts"
interface_file = "NONE"
rg_file = "proto/p_orchestrator/orch_prompt_assemble/orch_prompt_assemble.rg"
trg_file = "proto/p_orchestrator/orch_prompt_assemble/orch_prompt_assemble.trg"
topo_subdir = "NONE"
intent = "Assemble isolated role prompts from a LoopSkillPack."

[sites.cka_binding]
domain = "orch"
aggregate = "prompt"
action = "assemble"

[[sites]]
role = "DOMAIN_CORE"
impl_file = "orch_scenario_compose.ts"
interface_file = "NONE"
rg_file = "proto/p_orchestrator/orch_scenario_compose/orch_scenario_compose.rg"
trg_file = "proto/p_orchestrator/orch_scenario_compose/orch_scenario_compose.trg"
topo_subdir = "NONE"
intent = "Pure deterministic four-layer combinatorial scenario composer."

[sites.cka_binding]
domain = "orch"
aggregate = "scenario"
action = "compose"

[[sites]]
role = "ADAPTER"
impl_file = "orch_scenario_load.ts"
interface_file = "NONE"
rg_file = "proto/p_orchestrator/orch_scenario_load/orch_scenario_load.rg"
trg_file = "proto/p_orchestrator/orch_scenario_load/orch_scenario_load.trg"
topo_subdir = "NONE"
intent = "Load the five inert UX scenario banks and delegate resolution to orch_scenario_compose."

[sites.cka_binding]
domain = "orch"
aggregate = "scenario"
action = "load"

[[sites]]
role = "ADAPTER"
impl_file = "orch_skill_load.ts"
interface_file = "NONE"
rg_file = "proto/p_orchestrator/orch_skill_load/orch_skill_load.rg"
trg_file = "proto/p_orchestrator/orch_skill_load/orch_skill_load.trg"
topo_subdir = "NONE"
intent = "Load the built-in LoopSkillPack."

[sites.cka_binding]
domain = "orch"
aggregate = "skill"
action = "load"

[[sites]]
role = "ADAPTER"
impl_file = "orch_plane_compose.ts"
interface_file = "NONE"
rg_file = "proto/p_orchestrator/orch_plane_compose/orch_plane_compose.rg"
trg_file = "proto/p_orchestrator/orch_plane_compose/orch_plane_compose.trg"
topo_subdir = "NONE"
intent = "Composition root that binds ports and connector calls."

[sites.cka_binding]
domain = "orch"
aggregate = "plane"
action = "compose"

[[sites]]
role = "PORT"
impl_file = "orch_run_port.ts"
interface_file = "NONE"
rg_file = "proto/p_orchestrator/orch_run_port/orch_run_port.rg"
trg_file = "proto/p_orchestrator/orch_run_port/orch_run_port.trg"
topo_subdir = "NONE"
intent = "Closed signatures for round snapshots, run state store, and FSM dispatch."

[sites.cka_binding]
domain = "orch"
aggregate = "run"
action = "port"

[[sites]]
role = "ADAPTER"
impl_file = "orch_snapshot_write.ts"
interface_file = "NONE"
rg_file = "proto/p_orchestrator/orch_snapshot_write/orch_snapshot_write.rg"
trg_file = "proto/p_orchestrator/orch_snapshot_write/orch_snapshot_write.trg"
topo_subdir = "NONE"
intent = "Atomically persist per-round preview snapshots and manifest under var/preview/<page_id>/."

[sites.cka_binding]
domain = "orch"
aggregate = "snapshot"
action = "write"

[[sites]]
role = "ADAPTER"
impl_file = "orch_run_store.ts"
interface_file = "NONE"
rg_file = "proto/p_orchestrator/orch_run_store/orch_run_store.rg"
trg_file = "proto/p_orchestrator/orch_run_store/orch_run_store.trg"
topo_subdir = "NONE"
intent = "Atomically read and write var/runs/<run_id>/state.json with strict run_id validation."

[sites.cka_binding]
domain = "orch"
aggregate = "run"
action = "store"

[[sites]]
role = "ADAPTER"
impl_file = "orch_run_dispatch.ts"
interface_file = "NONE"
rg_file = "proto/p_orchestrator/orch_run_dispatch/orch_run_dispatch.rg"
trg_file = "proto/p_orchestrator/orch_run_dispatch/orch_run_dispatch.trg"
topo_subdir = "NONE"
intent = "Sync/async FSM runner with encapsulated activeRuns lock, crash-zombie takeover, and resume/budget caps."

[sites.cka_binding]
domain = "orch"
aggregate = "run"
action = "dispatch"

[[intra_plane_edges]]
edge_id = "edge_orch_pipeline_port_to_orch_scenario_port"
edge_kind = "PORT"
from_cka = "orch.pipeline.port"
to_cka = "orch.scenario.port"
intent = "orch_pipeline_port uses orch_scenario_port"

[[intra_plane_edges]]
edge_id = "edge_orch_pipeline_port_to_orch_skill_port"
edge_kind = "PORT"
from_cka = "orch.pipeline.port"
to_cka = "orch.skill.port"
intent = "orch_pipeline_port uses orch_skill_port"

[[intra_plane_edges]]
edge_id = "edge_orch_pipeline_run_to_orch_pipeline_port"
edge_kind = "PORT"
from_cka = "orch.pipeline.run"
to_cka = "orch.pipeline.port"
intent = "orch_pipeline_run uses orch_pipeline_port"

[[intra_plane_edges]]
edge_id = "edge_orch_pipeline_run_to_orch_skill_port"
edge_kind = "PORT"
from_cka = "orch.pipeline.run"
to_cka = "orch.skill.port"
intent = "orch_pipeline_run uses orch_skill_port"

[[intra_plane_edges]]
edge_id = "edge_orch_prompt_assemble_to_orch_pipeline_port"
edge_kind = "PORT"
from_cka = "orch.prompt.assemble"
to_cka = "orch.pipeline.port"
intent = "orch_prompt_assemble uses orch_pipeline_port"

[[intra_plane_edges]]
edge_id = "edge_orch_scenario_compose_to_orch_scenario_port"
edge_kind = "PORT"
from_cka = "orch.scenario.compose"
to_cka = "orch.scenario.port"
intent = "orch_scenario_compose uses orch_scenario_port"

[[intra_plane_edges]]
edge_id = "edge_orch_scenario_load_to_orch_scenario_port"
edge_kind = "PORT"
from_cka = "orch.scenario.load"
to_cka = "orch.scenario.port"
intent = "orch_scenario_load uses orch_scenario_port"

[[intra_plane_edges]]
edge_id = "edge_orch_scenario_load_to_orch_scenario_compose"
edge_kind = "PORT"
from_cka = "orch.scenario.load"
to_cka = "orch.scenario.compose"
intent = "orch_scenario_load delegates composition to orch_scenario_compose"

[[intra_plane_edges]]
edge_id = "edge_orch_skill_load_to_orch_skill_port"
edge_kind = "PORT"
from_cka = "orch.skill.load"
to_cka = "orch.skill.port"
intent = "orch_skill_load uses orch_skill_port"

[[intra_plane_edges]]
edge_id = "edge_orch_plane_compose_to_orch_pipeline_port"
edge_kind = "PORT"
from_cka = "orch.plane.compose"
to_cka = "orch.pipeline.port"
intent = "orch_plane_compose uses orch_pipeline_port"

[[intra_plane_edges]]
edge_id = "edge_orch_plane_compose_to_orch_pipeline_run"
edge_kind = "PORT"
from_cka = "orch.plane.compose"
to_cka = "orch.pipeline.run"
intent = "orch_plane_compose uses orch_pipeline_run"

[[intra_plane_edges]]
edge_id = "edge_orch_plane_compose_to_orch_prompt_assemble"
edge_kind = "PORT"
from_cka = "orch.plane.compose"
to_cka = "orch.prompt.assemble"
intent = "orch_plane_compose uses orch_prompt_assemble"

[[intra_plane_edges]]
edge_id = "edge_orch_plane_compose_to_orch_scenario_load"
edge_kind = "PORT"
from_cka = "orch.plane.compose"
to_cka = "orch.scenario.load"
intent = "orch_plane_compose uses orch_scenario_load"

[[intra_plane_edges]]
edge_id = "edge_orch_plane_compose_to_orch_skill_load"
edge_kind = "PORT"
from_cka = "orch.plane.compose"
to_cka = "orch.skill.load"
intent = "orch_plane_compose uses orch_skill_load"

[[intra_plane_edges]]
edge_id = "edge_orch_pipeline_port_to_orch_run_port"
edge_kind = "PORT"
from_cka = "orch.pipeline.port"
to_cka = "orch.run.port"
intent = "orch_pipeline_port uses orch_run_port"

[[intra_plane_edges]]
edge_id = "edge_orch_pipeline_run_to_orch_run_port"
edge_kind = "PORT"
from_cka = "orch.pipeline.run"
to_cka = "orch.run.port"
intent = "orch_pipeline_run uses orch_run_port"

[[intra_plane_edges]]
edge_id = "edge_orch_snapshot_write_to_orch_run_port"
edge_kind = "PORT"
from_cka = "orch.snapshot.write"
to_cka = "orch.run.port"
intent = "orch_snapshot_write uses orch_run_port"

[[intra_plane_edges]]
edge_id = "edge_orch_run_store_to_orch_run_port"
edge_kind = "PORT"
from_cka = "orch.run.store"
to_cka = "orch.run.port"
intent = "orch_run_store uses orch_run_port"

[[intra_plane_edges]]
edge_id = "edge_orch_run_dispatch_to_orch_run_port"
edge_kind = "PORT"
from_cka = "orch.run.dispatch"
to_cka = "orch.run.port"
intent = "orch_run_dispatch uses orch_run_port"

[[intra_plane_edges]]
edge_id = "edge_orch_run_dispatch_to_orch_pipeline_port"
edge_kind = "PORT"
from_cka = "orch.run.dispatch"
to_cka = "orch.pipeline.port"
intent = "orch_run_dispatch uses orch_pipeline_port"

[[intra_plane_edges]]
edge_id = "edge_orch_run_dispatch_to_orch_pipeline_run"
edge_kind = "PORT"
from_cka = "orch.run.dispatch"
to_cka = "orch.pipeline.run"
intent = "orch_run_dispatch delegates round execution to orch_pipeline_run"

[[intra_plane_edges]]
edge_id = "edge_orch_plane_compose_to_orch_run_port"
edge_kind = "PORT"
from_cka = "orch.plane.compose"
to_cka = "orch.run.port"
intent = "orch_plane_compose uses orch_run_port"

[[intra_plane_edges]]
edge_id = "edge_orch_plane_compose_to_orch_snapshot_write"
edge_kind = "PORT"
from_cka = "orch.plane.compose"
to_cka = "orch.snapshot.write"
intent = "orch_plane_compose uses orch_snapshot_write"

[[intra_plane_edges]]
edge_id = "edge_orch_plane_compose_to_orch_run_store"
edge_kind = "PORT"
from_cka = "orch.plane.compose"
to_cka = "orch.run.store"
intent = "orch_plane_compose uses orch_run_store"

[[intra_plane_edges]]
edge_id = "edge_orch_plane_compose_to_orch_run_dispatch"
edge_kind = "PORT"
from_cka = "orch.plane.compose"
to_cka = "orch.run.dispatch"
intent = "orch_plane_compose uses orch_run_dispatch"
