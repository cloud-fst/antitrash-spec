[header]
schema_version = "2.0"
trg_id = "trg_orch_prompt_assemble_001"
rg_ref = "proto/p_orchestrator/orch_prompt_assemble/orch_prompt_assemble.rg"
site_id = "orch_prompt_assemble"
law_rank = 0
lang = "ts"
source_digest = "sha256:77aefc68a158cf44a247913811bc10e6da3663371b08148cf5257aeb5ca48cd1"

[[edges]]
edge_id = "e001"
caller_symbol = "assemblePrompt"
caller_file = "impl/p_orchestrator/orch_prompt_assemble/orch_prompt_assemble.ts"
caller_line = 15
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
caller_symbol = "assemblePrompt"
caller_file = "impl/p_orchestrator/orch_prompt_assemble/orch_prompt_assemble.ts"
caller_line = 15
callee_symbol = "Scenario"
callee_site = "ssot_scenario_query"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 79
target_end_line = 89

[[edges]]
edge_id = "e003"
caller_symbol = "assemblePrompt"
caller_file = "impl/p_orchestrator/orch_prompt_assemble/orch_prompt_assemble.ts"
caller_line = 19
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
caller_symbol = "assemblePrompt"
caller_file = "impl/p_orchestrator/orch_prompt_assemble/orch_prompt_assemble.ts"
caller_line = 24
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
caller_symbol = "assemblePrompt"
caller_file = "impl/p_orchestrator/orch_prompt_assemble/orch_prompt_assemble.ts"
caller_line = 41
callee_symbol = "JsonValue"
callee_site = "ssot_axiom_schema"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 3
target_end_line = 9

[[edges]]
edge_id = "e006"
caller_symbol = "assemblePrompt"
caller_file = "impl/p_orchestrator/orch_prompt_assemble/orch_prompt_assemble.ts"
caller_line = 53
callee_symbol = "Scenario"
callee_site = "ssot_scenario_query"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_scenario_query/ssot_scenario_query.ts"
target_start_line = 79
target_end_line = 89

[[edges]]
edge_id = "e007"
caller_symbol = "assemblePrompt"
caller_file = "impl/p_orchestrator/orch_prompt_assemble/orch_prompt_assemble.ts"
caller_line = 66
callee_symbol = "PromptSlot"
callee_site = "ssot_loop_skill"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_loop_skill/ssot_loop_skill.ts"
target_start_line = 20
target_end_line = 20

[[edges]]
edge_id = "e008"
caller_symbol = "assemblePrompt"
caller_file = "impl/p_orchestrator/orch_prompt_assemble/orch_prompt_assemble.ts"
caller_line = 66
callee_symbol = "JsonValue"
callee_site = "ssot_axiom_schema"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 3
target_end_line = 9

[[edges]]
edge_id = "e009"
caller_symbol = "assemblePrompt"
caller_file = "impl/p_orchestrator/orch_prompt_assemble/orch_prompt_assemble.ts"
caller_line = 73
callee_symbol = "AssemblePrompt"
callee_site = "orch_pipeline_port"
bond_id = "edge_orch_prompt_assemble_to_orch_pipeline_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_orchestrator/orch_pipeline_port/orch_pipeline_port.ts"
target_start_line = 22
target_end_line = 22

[[edges]]
edge_id = "e010"
caller_symbol = "assemblePrompt"
caller_file = "impl/p_orchestrator/orch_prompt_assemble/orch_prompt_assemble.ts"
caller_line = 77
callee_symbol = "PROMPT_SLOTS"
callee_site = "ssot_loop_skill"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_ssot/ssot_loop_skill/ssot_loop_skill.ts"
target_start_line = 6
target_end_line = 19

[[edges]]
edge_id = "e011"
caller_symbol = "assemblePrompt"
caller_file = "impl/p_orchestrator/orch_prompt_assemble/orch_prompt_assemble.ts"
caller_line = 78
callee_symbol = "PromptSlot"
callee_site = "ssot_loop_skill"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_loop_skill/ssot_loop_skill.ts"
target_start_line = 20
target_end_line = 20
