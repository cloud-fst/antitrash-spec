[header]
schema_version = "2.0"
trg_id = "trg_mcp_preview_serve_001"
rg_ref = "proto/p_mcp_entry/mcp_preview_serve/mcp_preview_serve.rg"
site_id = "mcp_preview_serve"
law_rank = 0
lang = "ts"
source_digest = "sha256:430ae7e4583879c1ed132d79fae80bafed7524e92e506e76a3390e33766db4ee"

[[edges]]
edge_id = "e001"
caller_symbol = "publishPreview"
caller_file = "impl/p_mcp_entry/mcp_preview_serve/mcp_preview_serve.ts"
caller_line = 21
callee_symbol = "RenderResult"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_mcp_entry"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 154
target_end_line = 162

[[edges]]
edge_id = "e002"
caller_symbol = "startPreviewServer"
caller_file = "impl/p_mcp_entry/mcp_preview_serve/mcp_preview_serve.ts"
caller_line = 22
callee_symbol = "RenderCall"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_mcp_entry"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 147
target_end_line = 152

[[edges]]
edge_id = "e003"
caller_symbol = "startPreviewServer"
caller_file = "impl/p_mcp_entry/mcp_preview_serve/mcp_preview_serve.ts"
caller_line = 23
callee_symbol = "EntryContext"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_mcp_entry"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 212
target_end_line = 220

[[edges]]
edge_id = "e004"
caller_symbol = "startPreviewServer"
caller_file = "impl/p_mcp_entry/mcp_preview_serve/mcp_preview_serve.ts"
caller_line = 26
callee_symbol = "SAFE_ID_PATTERN"
callee_site = "ssot_run_state"
bond_id = "ssot_mcp_entry"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 21
target_end_line = 21

[[edges]]
edge_id = "e005"
caller_symbol = "startPreviewServer"
caller_file = "impl/p_mcp_entry/mcp_preview_serve/mcp_preview_serve.ts"
caller_line = 58
callee_symbol = "Failure"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_mcp_entry"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 39
target_end_line = 44

[[edges]]
edge_id = "e006"
caller_symbol = "startPreviewServer"
caller_file = "impl/p_mcp_entry/mcp_preview_serve/mcp_preview_serve.ts"
caller_line = 82
callee_symbol = "PLAYGROUND_MAX_ROUNDS"
callee_site = "ssot_run_state"
bond_id = "ssot_mcp_entry"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 19
target_end_line = 19

[[edges]]
edge_id = "e007"
caller_symbol = "publishPreview"
caller_file = "impl/p_mcp_entry/mcp_preview_serve/mcp_preview_serve.ts"
caller_line = 86
callee_symbol = "EntryContext"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_mcp_entry"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 212
target_end_line = 220

[[edges]]
edge_id = "e008"
caller_symbol = "publishPreview"
caller_file = "impl/p_mcp_entry/mcp_preview_serve/mcp_preview_serve.ts"
caller_line = 88
callee_symbol = "EntryContext"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_mcp_entry"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 212
target_end_line = 220

[[edges]]
edge_id = "e009"
caller_symbol = "publishPreview"
caller_file = "impl/p_mcp_entry/mcp_preview_serve/mcp_preview_serve.ts"
caller_line = 88
callee_symbol = "RenderCall"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_mcp_entry"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 147
target_end_line = 152

[[edges]]
edge_id = "e010"
caller_symbol = "publishPreview"
caller_file = "impl/p_mcp_entry/mcp_preview_serve/mcp_preview_serve.ts"
caller_line = 92
callee_symbol = "wrapWireframe"
callee_site = "mcp_playground_render"
bond_id = "edge_mcp_preview_serve_to_mcp_playground_render"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_mcp_entry/mcp_playground_render/mcp_playground_render.ts"
target_start_line = 169
target_end_line = 173

[[edges]]
edge_id = "e011"
caller_symbol = "startPreviewServer"
caller_file = "impl/p_mcp_entry/mcp_preview_serve/mcp_preview_serve.ts"
caller_line = 97
callee_symbol = "RenderCall"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_mcp_entry"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 147
target_end_line = 152

[[edges]]
edge_id = "e012"
caller_symbol = "startPreviewServer"
caller_file = "impl/p_mcp_entry/mcp_preview_serve/mcp_preview_serve.ts"
caller_line = 97
callee_symbol = "EntryContext"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_mcp_entry"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 212
target_end_line = 220

[[edges]]
edge_id = "e013"
caller_symbol = "startPreviewServer"
caller_file = "impl/p_mcp_entry/mcp_preview_serve/mcp_preview_serve.ts"
caller_line = 100
callee_symbol = "forwardRenderWireframe"
callee_site = "mcp_core_forward"
bond_id = "@P_conn_mcp_entry_spec_core"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/connectors/p_conn_mcp_entry_spec_core/mcp_core_forward/mcp_core_forward.ts"
target_start_line = 22
target_end_line = 24

[[edges]]
edge_id = "e014"
caller_symbol = "startPreviewServer"
caller_file = "impl/p_mcp_entry/mcp_preview_serve/mcp_preview_serve.ts"
caller_line = 101
callee_symbol = "wrapWireframe"
callee_site = "mcp_playground_render"
bond_id = "edge_mcp_preview_serve_to_mcp_playground_render"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_mcp_entry/mcp_playground_render/mcp_playground_render.ts"
target_start_line = 169
target_end_line = 173

[[edges]]
edge_id = "e015"
caller_symbol = "startPreviewServer"
caller_file = "impl/p_mcp_entry/mcp_preview_serve/mcp_preview_serve.ts"
caller_line = 104
callee_symbol = "EntryContext"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_mcp_entry"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 212
target_end_line = 220

[[edges]]
edge_id = "e016"
caller_symbol = "startPreviewServer"
caller_file = "impl/p_mcp_entry/mcp_preview_serve/mcp_preview_serve.ts"
caller_line = 116
callee_symbol = "EntryContext"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_mcp_entry"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 212
target_end_line = 220

[[edges]]
edge_id = "e017"
caller_symbol = "startPreviewServer"
caller_file = "impl/p_mcp_entry/mcp_preview_serve/mcp_preview_serve.ts"
caller_line = 117
callee_symbol = "forwardGetPageList"
callee_site = "mcp_core_forward"
bond_id = "@P_conn_mcp_entry_spec_core"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/connectors/p_conn_mcp_entry_spec_core/mcp_core_forward/mcp_core_forward.ts"
target_start_line = 18
target_end_line = 20

[[edges]]
edge_id = "e018"
caller_symbol = "startPreviewServer"
caller_file = "impl/p_mcp_entry/mcp_preview_serve/mcp_preview_serve.ts"
caller_line = 126
callee_symbol = "EntryContext"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_mcp_entry"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 212
target_end_line = 220

[[edges]]
edge_id = "e019"
caller_symbol = "startPreviewServer"
caller_file = "impl/p_mcp_entry/mcp_preview_serve/mcp_preview_serve.ts"
caller_line = 126
callee_symbol = "RoundManifest"
callee_site = "ssot_run_state"
bond_id = "ssot_mcp_entry"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 104
target_end_line = 110

[[edges]]
edge_id = "e020"
caller_symbol = "startPreviewServer"
caller_file = "impl/p_mcp_entry/mcp_preview_serve/mcp_preview_serve.ts"
caller_line = 130
callee_symbol = "RoundManifest"
callee_site = "ssot_run_state"
bond_id = "ssot_mcp_entry"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 104
target_end_line = 110

[[edges]]
edge_id = "e021"
caller_symbol = "startPreviewServer"
caller_file = "impl/p_mcp_entry/mcp_preview_serve/mcp_preview_serve.ts"
caller_line = 149
callee_symbol = "EntryContext"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_mcp_entry"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 212
target_end_line = 220

[[edges]]
edge_id = "e022"
caller_symbol = "startPreviewServer"
caller_file = "impl/p_mcp_entry/mcp_preview_serve/mcp_preview_serve.ts"
caller_line = 154
callee_symbol = "RoundUpdatedEvent"
callee_site = "mcp_playground_port"
bond_id = "edge_mcp_preview_serve_to_mcp_playground_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_mcp_entry/mcp_playground_port/mcp_playground_port.ts"
target_start_line = 14
target_end_line = 19

[[edges]]
edge_id = "e023"
caller_symbol = "startPreviewServer"
caller_file = "impl/p_mcp_entry/mcp_preview_serve/mcp_preview_serve.ts"
caller_line = 156
callee_symbol = "RoundManifest"
callee_site = "ssot_run_state"
bond_id = "ssot_mcp_entry"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_run_state/ssot_run_state.ts"
target_start_line = 104
target_end_line = 110

[[edges]]
edge_id = "e024"
caller_symbol = "startPreviewServer"
caller_file = "impl/p_mcp_entry/mcp_preview_serve/mcp_preview_serve.ts"
caller_line = 156
callee_symbol = "RoundUpdatedEvent"
callee_site = "mcp_playground_port"
bond_id = "edge_mcp_preview_serve_to_mcp_playground_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_mcp_entry/mcp_playground_port/mcp_playground_port.ts"
target_start_line = 14
target_end_line = 19

[[edges]]
edge_id = "e025"
caller_symbol = "startPreviewServer"
caller_file = "impl/p_mcp_entry/mcp_preview_serve/mcp_preview_serve.ts"
caller_line = 238
callee_symbol = "renderIndexPage"
callee_site = "mcp_playground_render"
bond_id = "edge_mcp_preview_serve_to_mcp_playground_render"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_mcp_entry/mcp_playground_render/mcp_playground_render.ts"
target_start_line = 349
target_end_line = 352

[[edges]]
edge_id = "e026"
caller_symbol = "startPreviewServer"
caller_file = "impl/p_mcp_entry/mcp_preview_serve/mcp_preview_serve.ts"
caller_line = 239
callee_symbol = "renderPlaygroundPage"
callee_site = "mcp_playground_render"
bond_id = "edge_mcp_preview_serve_to_mcp_playground_render"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_mcp_entry/mcp_playground_render/mcp_playground_render.ts"
target_start_line = 354
target_end_line = 393

[[edges]]
edge_id = "e027"
caller_symbol = "startPreviewServer"
caller_file = "impl/p_mcp_entry/mcp_preview_serve/mcp_preview_serve.ts"
caller_line = 253
callee_symbol = "renderPlaygroundPage"
callee_site = "mcp_playground_render"
bond_id = "edge_mcp_preview_serve_to_mcp_playground_render"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_mcp_entry/mcp_playground_render/mcp_playground_render.ts"
target_start_line = 354
target_end_line = 393

[[edges]]
edge_id = "e028"
caller_symbol = "startPreviewServer"
caller_file = "impl/p_mcp_entry/mcp_preview_serve/mcp_preview_serve.ts"
caller_line = 256
callee_symbol = "PLAYGROUND_JS"
callee_site = "mcp_playground_render"
bond_id = "edge_mcp_preview_serve_to_mcp_playground_render"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_mcp_entry/mcp_playground_render/mcp_playground_render.ts"
target_start_line = 202
target_end_line = 347

[[edges]]
edge_id = "e029"
caller_symbol = "startPreviewServer"
caller_file = "impl/p_mcp_entry/mcp_preview_serve/mcp_preview_serve.ts"
caller_line = 257
callee_symbol = "PLAYGROUND_CSS"
callee_site = "mcp_playground_render"
bond_id = "edge_mcp_preview_serve_to_mcp_playground_render"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_mcp_entry/mcp_playground_render/mcp_playground_render.ts"
target_start_line = 175
target_end_line = 200

[[edges]]
edge_id = "e030"
caller_symbol = "startPreviewServer"
caller_file = "impl/p_mcp_entry/mcp_preview_serve/mcp_preview_serve.ts"
caller_line = 267
callee_symbol = "forwardStartRun"
callee_site = "mcp_orch_forward"
bond_id = "@P_conn_mcp_entry_orchestrator"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/connectors/p_conn_mcp_entry_orchestrator/mcp_orch_forward/mcp_orch_forward.ts"
target_start_line = 30
target_end_line = 32

[[edges]]
edge_id = "e031"
caller_symbol = "startPreviewServer"
caller_file = "impl/p_mcp_entry/mcp_preview_serve/mcp_preview_serve.ts"
caller_line = 291
callee_symbol = "forwardGetRun"
callee_site = "mcp_orch_forward"
bond_id = "@P_conn_mcp_entry_orchestrator"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/connectors/p_conn_mcp_entry_orchestrator/mcp_orch_forward/mcp_orch_forward.ts"
target_start_line = 34
target_end_line = 36

[[edges]]
edge_id = "e032"
caller_symbol = "startPreviewServer"
caller_file = "impl/p_mcp_entry/mcp_preview_serve/mcp_preview_serve.ts"
caller_line = 304
callee_symbol = "forwardResumeRun"
callee_site = "mcp_orch_forward"
bond_id = "@P_conn_mcp_entry_orchestrator"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/connectors/p_conn_mcp_entry_orchestrator/mcp_orch_forward/mcp_orch_forward.ts"
target_start_line = 38
target_end_line = 40
