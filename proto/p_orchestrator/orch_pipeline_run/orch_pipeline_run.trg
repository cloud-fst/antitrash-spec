[header]
schema_version = "2.0"
trg_id = "trg_orch_pipeline_run_001"
rg_ref = "proto/p_orchestrator/orch_pipeline_run/orch_pipeline_run.rg"
site_id = "orch_pipeline_run"
law_rank = 0
lang = "ts"
source_digest = "sha256:648526cdebf5dae835ef283b3b631c22417ecd6e5688c5d7ac1040c7e7e1d312"

[[edges]]
edge_id = "e001"
caller_symbol = "runPipeline"
caller_file = "impl/p_orchestrator/orch_pipeline_run/orch_pipeline_run.ts"
caller_line = 17
callee_symbol = "JsonValue"
callee_site = "ssot_axiom_schema"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 3
target_end_line = 9

[[edges]]
edge_id = "e002"
caller_symbol = "runPipeline"
caller_file = "impl/p_orchestrator/orch_pipeline_run/orch_pipeline_run.ts"
caller_line = 18
callee_symbol = "RoundAudit"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 83
target_end_line = 89

[[edges]]
edge_id = "e003"
caller_symbol = "runPipeline"
caller_file = "impl/p_orchestrator/orch_pipeline_run/orch_pipeline_run.ts"
caller_line = 20
callee_symbol = "JsonValue"
callee_site = "ssot_axiom_schema"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 3
target_end_line = 9

[[edges]]
edge_id = "e004"
caller_symbol = "extractPageTraits"
caller_file = "impl/p_orchestrator/orch_pipeline_run/orch_pipeline_run.ts"
caller_line = 50
callee_symbol = "JsonValue"
callee_site = "ssot_axiom_schema"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 3
target_end_line = 9

[[edges]]
edge_id = "e005"
caller_symbol = "extractPageTraits"
caller_file = "impl/p_orchestrator/orch_pipeline_run/orch_pipeline_run.ts"
caller_line = 69
callee_symbol = "LivingSpec"
callee_site = "ssot_axiom_schema"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 160
target_end_line = 167

[[edges]]
edge_id = "e006"
caller_symbol = "extractPageTraits"
caller_file = "impl/p_orchestrator/orch_pipeline_run/orch_pipeline_run.ts"
caller_line = 70
callee_symbol = "JsonValue"
callee_site = "ssot_axiom_schema"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 3
target_end_line = 9

[[edges]]
edge_id = "e007"
caller_symbol = "extractPageTraits"
caller_file = "impl/p_orchestrator/orch_pipeline_run/orch_pipeline_run.ts"
caller_line = 71
callee_symbol = "PageTraits"
callee_site = "ssot_scenario_query"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 35
target_end_line = 45

[[edges]]
edge_id = "e008"
caller_symbol = "extractHotspotZones"
caller_file = "impl/p_orchestrator/orch_pipeline_run/orch_pipeline_run.ts"
caller_line = 191
callee_symbol = "Violation"
callee_site = "ssot_rule_catalog"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_rule_catalog/ssot_rule_catalog.ts"
target_start_line = 45
target_end_line = 49

[[edges]]
edge_id = "e009"
caller_symbol = "extractHotspotZones"
caller_file = "impl/p_orchestrator/orch_pipeline_run/orch_pipeline_run.ts"
caller_line = 192
callee_symbol = "FlowGap"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 68
target_end_line = 74

[[edges]]
edge_id = "e010"
caller_symbol = "runPipeline"
caller_file = "impl/p_orchestrator/orch_pipeline_run/orch_pipeline_run.ts"
caller_line = 232
callee_symbol = "SkillPack"
callee_site = "orch_skill_port"
bond_id = "edge_orch_pipeline_run_to_orch_skill_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_orchestrator/orch_skill_port/orch_skill_port.ts"
target_start_line = 5
target_end_line = 5

[[edges]]
edge_id = "e011"
caller_symbol = "runPipeline"
caller_file = "impl/p_orchestrator/orch_pipeline_run/orch_pipeline_run.ts"
caller_line = 234
callee_symbol = "GAP_KINDS"
callee_site = "ssot_scenario_query"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 47
target_end_line = 52

[[edges]]
edge_id = "e012"
caller_symbol = "runPipeline"
caller_file = "impl/p_orchestrator/orch_pipeline_run/orch_pipeline_run.ts"
caller_line = 238
callee_symbol = "SkillPack"
callee_site = "orch_skill_port"
bond_id = "edge_orch_pipeline_run_to_orch_skill_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_orchestrator/orch_skill_port/orch_skill_port.ts"
target_start_line = 5
target_end_line = 5

[[edges]]
edge_id = "e013"
caller_symbol = "runPipeline"
caller_file = "impl/p_orchestrator/orch_pipeline_run/orch_pipeline_run.ts"
caller_line = 242
callee_symbol = "JsonValue"
callee_site = "ssot_axiom_schema"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 3
target_end_line = 9

[[edges]]
edge_id = "e014"
caller_symbol = "runPipeline"
caller_file = "impl/p_orchestrator/orch_pipeline_run/orch_pipeline_run.ts"
caller_line = 242
callee_symbol = "SkillPack"
callee_site = "orch_skill_port"
bond_id = "edge_orch_pipeline_run_to_orch_skill_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_orchestrator/orch_skill_port/orch_skill_port.ts"
target_start_line = 5
target_end_line = 5

[[edges]]
edge_id = "e015"
caller_symbol = "runPipeline"
caller_file = "impl/p_orchestrator/orch_pipeline_run/orch_pipeline_run.ts"
caller_line = 263
callee_symbol = "RunPipeline"
callee_site = "orch_pipeline_port"
bond_id = "edge_orch_pipeline_run_to_orch_pipeline_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_orchestrator/orch_pipeline_port/orch_pipeline_port.ts"
target_start_line = 43
target_end_line = 43

[[edges]]
edge_id = "e016"
caller_symbol = "runPipeline"
caller_file = "impl/p_orchestrator/orch_pipeline_run/orch_pipeline_run.ts"
caller_line = 263
callee_symbol = "PipelineRunOptions"
callee_site = "orch_run_port"
bond_id = "edge_orch_pipeline_run_to_orch_run_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_orchestrator/orch_run_port/orch_run_port.ts"
target_start_line = 35
target_end_line = 39

[[edges]]
edge_id = "e017"
caller_symbol = "runPipeline"
caller_file = "impl/p_orchestrator/orch_pipeline_run/orch_pipeline_run.ts"
caller_line = 263
callee_symbol = "ProposeResult"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 124
target_end_line = 133

[[edges]]
edge_id = "e018"
caller_symbol = "runPipeline"
caller_file = "impl/p_orchestrator/orch_pipeline_run/orch_pipeline_run.ts"
caller_line = 265
callee_symbol = "RoundAudit"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 83
target_end_line = 89

[[edges]]
edge_id = "e019"
caller_symbol = "runPipeline"
caller_file = "impl/p_orchestrator/orch_pipeline_run/orch_pipeline_run.ts"
caller_line = 266
callee_symbol = "JsonValue"
callee_site = "ssot_axiom_schema"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 3
target_end_line = 9

[[edges]]
edge_id = "e020"
caller_symbol = "runPipeline"
caller_file = "impl/p_orchestrator/orch_pipeline_run/orch_pipeline_run.ts"
caller_line = 267
callee_symbol = "ProposeResult"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 124
target_end_line = 133

[[edges]]
edge_id = "e021"
caller_symbol = "runPipeline"
caller_file = "impl/p_orchestrator/orch_pipeline_run/orch_pipeline_run.ts"
caller_line = 279
callee_symbol = "LivingSpec"
callee_site = "ssot_axiom_schema"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 160
target_end_line = 167

[[edges]]
edge_id = "e022"
caller_symbol = "runPipeline"
caller_file = "impl/p_orchestrator/orch_pipeline_run/orch_pipeline_run.ts"
caller_line = 295
callee_symbol = "JsonValue"
callee_site = "ssot_axiom_schema"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 3
target_end_line = 9

[[edges]]
edge_id = "e023"
caller_symbol = "runPipeline"
caller_file = "impl/p_orchestrator/orch_pipeline_run/orch_pipeline_run.ts"
caller_line = 296
callee_symbol = "Violation"
callee_site = "ssot_rule_catalog"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_rule_catalog/ssot_rule_catalog.ts"
target_start_line = 45
target_end_line = 49

[[edges]]
edge_id = "e024"
caller_symbol = "runPipeline"
caller_file = "impl/p_orchestrator/orch_pipeline_run/orch_pipeline_run.ts"
caller_line = 297
callee_symbol = "FlowGap"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 68
target_end_line = 74

[[edges]]
edge_id = "e025"
caller_symbol = "runPipeline"
caller_file = "impl/p_orchestrator/orch_pipeline_run/orch_pipeline_run.ts"
caller_line = 302
callee_symbol = "LoopRole"
callee_site = "ssot_invoke_contract"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_invoke_contract/ssot_invoke_contract.ts"
target_start_line = 6
target_end_line = 6

[[edges]]
edge_id = "e026"
caller_symbol = "runPipeline"
caller_file = "impl/p_orchestrator/orch_pipeline_run/orch_pipeline_run.ts"
caller_line = 302
callee_symbol = "PromptContext"
callee_site = "orch_pipeline_port"
bond_id = "edge_orch_pipeline_run_to_orch_pipeline_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_orchestrator/orch_pipeline_port/orch_pipeline_port.ts"
target_start_line = 13
target_end_line = 13

[[edges]]
edge_id = "e027"
caller_symbol = "runPipeline"
caller_file = "impl/p_orchestrator/orch_pipeline_run/orch_pipeline_run.ts"
caller_line = 302
callee_symbol = "JsonValue"
callee_site = "ssot_axiom_schema"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 3
target_end_line = 9

[[edges]]
edge_id = "e028"
caller_symbol = "runPipeline"
caller_file = "impl/p_orchestrator/orch_pipeline_run/orch_pipeline_run.ts"
caller_line = 338
callee_symbol = "HARD_MAX_SCENARIOS"
callee_site = "ssot_scenario_query"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 19
target_end_line = 19

[[edges]]
edge_id = "e029"
caller_symbol = "runPipeline"
caller_file = "impl/p_orchestrator/orch_pipeline_run/orch_pipeline_run.ts"
caller_line = 343
callee_symbol = "FlowGap"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 68
target_end_line = 74

[[edges]]
edge_id = "e030"
caller_symbol = "runPipeline"
caller_file = "impl/p_orchestrator/orch_pipeline_run/orch_pipeline_run.ts"
caller_line = 352
callee_symbol = "Violation"
callee_site = "ssot_rule_catalog"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_rule_catalog/ssot_rule_catalog.ts"
target_start_line = 45
target_end_line = 49

[[edges]]
edge_id = "e031"
caller_symbol = "runPipeline"
caller_file = "impl/p_orchestrator/orch_pipeline_run/orch_pipeline_run.ts"
caller_line = 359
callee_symbol = "RoundAudit"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 83
target_end_line = 89
