[header]
schema_version = "2.0"
trg_id = "trg_orch_skill_port_001"
rg_ref = "proto/p_orchestrator/orch_skill_port/orch_skill_port.rg"
site_id = "orch_skill_port"
law_rank = 0
lang = "ts"
source_digest = "sha256:07f0206081a3ebb7c74bacfca2187b6c9c9b9c4219e613d4d612f2cc0041303f"

[[edges]]
edge_id = "e001"
caller_symbol = "SkillPack"
caller_file = "impl/p_orchestrator/orch_skill_port/orch_skill_port.ts"
caller_line = 5
callee_symbol = "LoopSkillPack"
callee_site = "ssot_loop_skill"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_loop_skill/ssot_loop_skill.ts"
target_start_line = 46
target_end_line = 53
