[header]
schema_version = "2.0"
trg_id = "trg_orch_run_store_001"
rg_ref = "proto/p_orchestrator/orch_run_store/orch_run_store.rg"
site_id = "orch_run_store"
law_rank = 0
lang = "ts"
source_digest = "sha256:bab8fbab76c4fe1c0fe2f58d0ac814dfe0a5e34d70cb5617c4314c0cefa9889e"

[[edges]]
edge_id = "e001"
caller_symbol = "createRunStore"
caller_file = "impl/p_orchestrator/orch_run_store/orch_run_store.ts"
caller_line = 37
callee_symbol = "RunStore"
callee_site = "orch_run_port"
bond_id = "edge_orch_run_store_to_orch_run_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_orchestrator/orch_run_port/orch_run_port.ts"
target_start_line = 43
target_end_line = 47

[[edges]]
edge_id = "e002"
caller_symbol = "createRunStore"
caller_file = "impl/p_orchestrator/orch_run_store/orch_run_store.ts"
caller_line = 40
callee_symbol = "RunStateRecord"
callee_site = "ssot_run_state"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 57
target_end_line = 78

[[edges]]
edge_id = "e003"
caller_symbol = "createRunStore"
caller_file = "impl/p_orchestrator/orch_run_store/orch_run_store.ts"
caller_line = 47
callee_symbol = "RunStateRecord"
callee_site = "ssot_run_state"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 57
target_end_line = 78

[[edges]]
edge_id = "e004"
caller_symbol = "createRunStore"
caller_file = "impl/p_orchestrator/orch_run_store/orch_run_store.ts"
caller_line = 52
callee_symbol = "RunStateRecord"
callee_site = "ssot_run_state"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 57
target_end_line = 78
