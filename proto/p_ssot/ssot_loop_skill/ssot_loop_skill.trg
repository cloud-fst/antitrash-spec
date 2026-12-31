[header]
schema_version = "2.0"
trg_id = "trg_ssot_loop_skill_001"
rg_ref = "proto/p_ssot/ssot_loop_skill/ssot_loop_skill.rg"
site_id = "ssot_loop_skill"
law_rank = 0
lang = "ts"
source_digest = "sha256:6e45259ea4541372c309927f7382158e92140c194fd455dbb7d67d7697672d0d"

[[edges]]
edge_id = "e001"
caller_symbol = "LoopSkillPack"
caller_file = "impl/p_ssot/ssot_loop_skill/ssot_loop_skill.ts"
caller_line = 48
callee_symbol = "LoopRole"
callee_site = "ssot_invoke_contract"
bond_id = "edge_ssot_loop_skill_to_ssot_invoke_contract"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_invoke_contract/ssot_invoke_contract.ts"
target_start_line = 6
target_end_line = 6

[[edges]]
edge_id = "e002"
caller_symbol = "LoopSkillPack"
caller_file = "impl/p_ssot/ssot_loop_skill/ssot_loop_skill.ts"
caller_line = 52
callee_symbol = "ScenarioQuery"
callee_site = "ssot_scenario_query"
bond_id = "edge_ssot_loop_skill_to_ssot_scenario_query"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 69
target_end_line = 77
