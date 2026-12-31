[header]
schema_version = "2.0"
trg_id = "trg_orch_skill_load_001"
rg_ref = "proto/p_orchestrator/orch_skill_load/orch_skill_load.rg"
site_id = "orch_skill_load"
law_rank = 0
lang = "ts"
source_digest = "sha256:3c186c9003cea573eb1f79359c9c0beabc62d2967387a85bcddaa63b14f69e84"

[[edges]]
edge_id = "e001"
caller_symbol = "parseLoopSkillPack"
caller_file = "impl/p_orchestrator/orch_skill_load/orch_skill_load.ts"
caller_line = 27
callee_symbol = "PROMPT_SLOTS"
callee_site = "ssot_loop_skill"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_ssot/ssot_loop_skill/ssot_loop_skill.ts"
target_start_line = 6
target_end_line = 19

[[edges]]
edge_id = "e002"
caller_symbol = "parseLoopSkillPack"
caller_file = "impl/p_orchestrator/orch_skill_load/orch_skill_load.ts"
caller_line = 43
callee_symbol = "LOOP_ROLES"
callee_site = "ssot_invoke_contract"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_ssot/ssot_invoke_contract/ssot_invoke_contract.ts"
target_start_line = 5
target_end_line = 5

[[edges]]
edge_id = "e003"
caller_symbol = "parseLoopSkillPack"
caller_file = "impl/p_orchestrator/orch_skill_load/orch_skill_load.ts"
caller_line = 69
callee_symbol = "SCENARIO_QUERY_CATEGORIES"
callee_site = "ssot_scenario_query"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 11
target_end_line = 14

[[edges]]
edge_id = "e004"
caller_symbol = "parseLoopSkillPack"
caller_file = "impl/p_orchestrator/orch_skill_load/orch_skill_load.ts"
caller_line = 81
callee_symbol = "HARD_MAX_SCENARIOS"
callee_site = "ssot_scenario_query"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 19
target_end_line = 19

[[edges]]
edge_id = "e005"
caller_symbol = "parseLoopSkillPack"
caller_file = "impl/p_orchestrator/orch_skill_load/orch_skill_load.ts"
caller_line = 87
callee_symbol = "SkillPack"
callee_site = "orch_skill_port"
bond_id = "edge_orch_skill_load_to_orch_skill_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_orchestrator/orch_skill_port/orch_skill_port.ts"
target_start_line = 5
target_end_line = 5

[[edges]]
edge_id = "e006"
caller_symbol = "loadLoopSkillPack"
caller_file = "impl/p_orchestrator/orch_skill_load/orch_skill_load.ts"
caller_line = 93
callee_symbol = "LoadLoopSkillPack"
callee_site = "orch_skill_port"
bond_id = "edge_orch_skill_load_to_orch_skill_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_orchestrator/orch_skill_port/orch_skill_port.ts"
target_start_line = 6
target_end_line = 6

[[edges]]
edge_id = "e007"
caller_symbol = "loadLoopSkillPack"
caller_file = "impl/p_orchestrator/orch_skill_load/orch_skill_load.ts"
caller_line = 93
callee_symbol = "builtin"
callee_site = "loop_skill_pack"
bond_id = "edge_orch_skill_load_to_orch_skill_port"
resolution = "explicit"
mechanism = "static_data_bind"
target_file = "impl/p_orchestrator/orch_skill_load/loop_skill_pack.json"
target_start_line = 1
target_end_line = 66
