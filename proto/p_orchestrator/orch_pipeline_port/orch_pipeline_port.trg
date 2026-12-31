[header]
schema_version = "2.0"
trg_id = "trg_orch_pipeline_port_001"
rg_ref = "proto/p_orchestrator/orch_pipeline_port/orch_pipeline_port.rg"
site_id = "orch_pipeline_port"
law_rank = 0
lang = "ts"
source_digest = "sha256:2454f166587dc8f14338f2baee54fd89b6492c73ab40acf1ed0d7bfe3ff807e4"

[[edges]]
edge_id = "e001"
caller_symbol = "PromptContext"
caller_file = "impl/p_orchestrator/orch_pipeline_port/orch_pipeline_port.ts"
caller_line = 13
callee_symbol = "PromptSlot"
callee_site = "ssot_loop_skill"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_loop_skill/ssot_loop_skill.ts"
target_start_line = 20
target_end_line = 20

[[edges]]
edge_id = "e002"
caller_symbol = "PromptContext"
caller_file = "impl/p_orchestrator/orch_pipeline_port/orch_pipeline_port.ts"
caller_line = 13
callee_symbol = "JsonValue"
callee_site = "ssot_axiom_schema"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 3
target_end_line = 9

[[edges]]
edge_id = "e003"
caller_symbol = "AssembledPrompt"
caller_file = "impl/p_orchestrator/orch_pipeline_port/orch_pipeline_port.ts"
caller_line = 16
callee_symbol = "LoopRole"
callee_site = "ssot_invoke_contract"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_invoke_contract/ssot_invoke_contract.ts"
target_start_line = 6
target_end_line = 6

[[edges]]
edge_id = "e004"
caller_symbol = "AssemblePrompt"
caller_file = "impl/p_orchestrator/orch_pipeline_port/orch_pipeline_port.ts"
caller_line = 22
callee_symbol = "SkillPack"
callee_site = "orch_skill_port"
bond_id = "edge_orch_pipeline_port_to_orch_skill_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_orchestrator/orch_skill_port/orch_skill_port.ts"
target_start_line = 5
target_end_line = 5

[[edges]]
edge_id = "e005"
caller_symbol = "AssemblePrompt"
caller_file = "impl/p_orchestrator/orch_pipeline_port/orch_pipeline_port.ts"
caller_line = 22
callee_symbol = "LoopRole"
callee_site = "ssot_invoke_contract"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_invoke_contract/ssot_invoke_contract.ts"
target_start_line = 6
target_end_line = 6

[[edges]]
edge_id = "e006"
caller_symbol = "Invoke"
caller_file = "impl/p_orchestrator/orch_pipeline_port/orch_pipeline_port.ts"
caller_line = 23
callee_symbol = "InvokeRequest"
callee_site = "ssot_invoke_contract"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_invoke_contract/ssot_invoke_contract.ts"
target_start_line = 19
target_end_line = 27

[[edges]]
edge_id = "e007"
caller_symbol = "Invoke"
caller_file = "impl/p_orchestrator/orch_pipeline_port/orch_pipeline_port.ts"
caller_line = 23
callee_symbol = "InvokeResult"
callee_site = "ssot_invoke_contract"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_invoke_contract/ssot_invoke_contract.ts"
target_start_line = 39
target_end_line = 52

[[edges]]
edge_id = "e008"
caller_symbol = "Judge"
caller_file = "impl/p_orchestrator/orch_pipeline_port/orch_pipeline_port.ts"
caller_line = 24
callee_symbol = "ValidateCall"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 135
target_end_line = 138

[[edges]]
edge_id = "e009"
caller_symbol = "Judge"
caller_file = "impl/p_orchestrator/orch_pipeline_port/orch_pipeline_port.ts"
caller_line = 24
callee_symbol = "ValidationResult"
callee_site = "ssot_rule_catalog"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_rule_catalog/ssot_rule_catalog.ts"
target_start_line = 51
target_end_line = 53

[[edges]]
edge_id = "e010"
caller_symbol = "DescribeAxioms"
caller_file = "impl/p_orchestrator/orch_pipeline_port/orch_pipeline_port.ts"
caller_line = 25
callee_symbol = "AxiomCatalog"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 140
target_end_line = 145

[[edges]]
edge_id = "e011"
caller_symbol = "ReadPage"
caller_file = "impl/p_orchestrator/orch_pipeline_port/orch_pipeline_port.ts"
caller_line = 26
callee_symbol = "PageRef"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 91
target_end_line = 94

[[edges]]
edge_id = "e012"
caller_symbol = "ReadPage"
caller_file = "impl/p_orchestrator/orch_pipeline_port/orch_pipeline_port.ts"
caller_line = 26
callee_symbol = "ReadResult"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 186
target_end_line = 186

[[edges]]
edge_id = "e013"
caller_symbol = "SaveCandidate"
caller_file = "impl/p_orchestrator/orch_pipeline_port/orch_pipeline_port.ts"
caller_line = 27
callee_symbol = "CandidateInput"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 103
target_end_line = 111

[[edges]]
edge_id = "e014"
caller_symbol = "SaveCandidate"
caller_file = "impl/p_orchestrator/orch_pipeline_port/orch_pipeline_port.ts"
caller_line = 27
callee_symbol = "SaveResult"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 187
target_end_line = 187

[[edges]]
edge_id = "e015"
caller_symbol = "DiffSpecs"
caller_file = "impl/p_orchestrator/orch_pipeline_port/orch_pipeline_port.ts"
caller_line = 28
callee_symbol = "DiffCall"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 62
target_end_line = 66

[[edges]]
edge_id = "e016"
caller_symbol = "DiffSpecs"
caller_file = "impl/p_orchestrator/orch_pipeline_port/orch_pipeline_port.ts"
caller_line = 28
callee_symbol = "SpecDiff"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 53
target_end_line = 59

[[edges]]
edge_id = "e017"
caller_symbol = "PipelineDeps"
caller_file = "impl/p_orchestrator/orch_pipeline_port/orch_pipeline_port.ts"
caller_line = 31
callee_symbol = "LoadLoopSkillPack"
callee_site = "orch_skill_port"
bond_id = "edge_orch_pipeline_port_to_orch_skill_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_orchestrator/orch_skill_port/orch_skill_port.ts"
target_start_line = 6
target_end_line = 6

[[edges]]
edge_id = "e018"
caller_symbol = "PipelineDeps"
caller_file = "impl/p_orchestrator/orch_pipeline_port/orch_pipeline_port.ts"
caller_line = 32
callee_symbol = "ResolveScenarios"
callee_site = "orch_scenario_port"
bond_id = "edge_orch_pipeline_port_to_orch_scenario_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_orchestrator/orch_scenario_port/orch_scenario_port.ts"
target_start_line = 22
target_end_line = 22

[[edges]]
edge_id = "e019"
caller_symbol = "RunPipeline"
caller_file = "impl/p_orchestrator/orch_pipeline_port/orch_pipeline_port.ts"
caller_line = 43
callee_symbol = "ProposeCall"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 34
target_end_line = 37

[[edges]]
edge_id = "e020"
caller_symbol = "RunPipeline"
caller_file = "impl/p_orchestrator/orch_pipeline_port/orch_pipeline_port.ts"
caller_line = 43
callee_symbol = "PipelineRunOptions"
callee_site = "orch_run_port"
bond_id = "edge_orch_pipeline_port_to_orch_run_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_orchestrator/orch_run_port/orch_run_port.ts"
target_start_line = 35
target_end_line = 39

[[edges]]
edge_id = "e021"
caller_symbol = "RunPipeline"
caller_file = "impl/p_orchestrator/orch_pipeline_port/orch_pipeline_port.ts"
caller_line = 43
callee_symbol = "ProposeResult"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 124
target_end_line = 133
