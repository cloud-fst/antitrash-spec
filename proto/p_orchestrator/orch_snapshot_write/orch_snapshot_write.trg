[header]
schema_version = "2.0"
trg_id = "trg_orch_snapshot_write_001"
rg_ref = "proto/p_orchestrator/orch_snapshot_write/orch_snapshot_write.rg"
site_id = "orch_snapshot_write"
law_rank = 0
lang = "ts"
source_digest = "sha256:1cbd55880fd65e951f93b7958cd473f60ff22a21db1ab0418620c2556e5c9c7c"

[[edges]]
edge_id = "e001"
caller_symbol = "writeRoundSnapshot"
caller_file = "impl/p_orchestrator/orch_snapshot_write/orch_snapshot_write.ts"
caller_line = 7
callee_symbol = "SAFE_ID_PATTERN"
callee_site = "ssot_run_state"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 21
target_end_line = 21

[[edges]]
edge_id = "e002"
caller_symbol = "writeRoundSnapshot"
caller_file = "impl/p_orchestrator/orch_snapshot_write/orch_snapshot_write.ts"
caller_line = 32
callee_symbol = "RoundManifest"
callee_site = "ssot_run_state"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 104
target_end_line = 110

[[edges]]
edge_id = "e003"
caller_symbol = "writeRoundSnapshot"
caller_file = "impl/p_orchestrator/orch_snapshot_write/orch_snapshot_write.ts"
caller_line = 35
callee_symbol = "RoundManifest"
callee_site = "ssot_run_state"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 104
target_end_line = 110

[[edges]]
edge_id = "e004"
caller_symbol = "writeRoundSnapshot"
caller_file = "impl/p_orchestrator/orch_snapshot_write/orch_snapshot_write.ts"
caller_line = 49
callee_symbol = "WriteRoundSnapshot"
callee_site = "orch_run_port"
bond_id = "edge_orch_snapshot_write_to_orch_run_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_orchestrator/orch_run_port/orch_run_port.ts"
target_start_line = 41
target_end_line = 41

[[edges]]
edge_id = "e005"
caller_symbol = "writeRoundSnapshot"
caller_file = "impl/p_orchestrator/orch_snapshot_write/orch_snapshot_write.ts"
caller_line = 49
callee_symbol = "RoundSnapshot"
callee_site = "ssot_run_state"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 80
target_end_line = 92

[[edges]]
edge_id = "e006"
caller_symbol = "writeRoundSnapshot"
caller_file = "impl/p_orchestrator/orch_snapshot_write/orch_snapshot_write.ts"
caller_line = 63
callee_symbol = "RoundManifestEntry"
callee_site = "ssot_run_state"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 94
target_end_line = 102

[[edges]]
edge_id = "e007"
caller_symbol = "writeRoundSnapshot"
caller_file = "impl/p_orchestrator/orch_snapshot_write/orch_snapshot_write.ts"
caller_line = 73
callee_symbol = "RoundManifest"
callee_site = "ssot_run_state"
bond_id = "ssot_orchestrator"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 104
target_end_line = 110
