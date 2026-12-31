[header]
schema_version = "2.0"
trg_id = "trg_mcp_server_boot_001"
rg_ref = "proto/p_mcp_entry/mcp_server_boot/mcp_server_boot.rg"
site_id = "mcp_server_boot"
law_rank = 0
lang = "ts"
source_digest = "sha256:9f19fe7eb6860d985ad0d2de20dae857f89884bf93728a15f05070259455fb30"

[[edges]]
edge_id = "e001"
caller_symbol = "BootedServer"
caller_file = "impl/p_mcp_entry/mcp_server_boot/mcp_server_boot.ts"
caller_line = 15
callee_symbol = "EntryContext"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_mcp_entry"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 212
target_end_line = 220

[[edges]]
edge_id = "e002"
caller_symbol = "bootServer"
caller_file = "impl/p_mcp_entry/mcp_server_boot/mcp_server_boot.ts"
caller_line = 53
callee_symbol = "EntryContext"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_mcp_entry"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 212
target_end_line = 220

[[edges]]
edge_id = "e003"
caller_symbol = "bootServer"
caller_file = "impl/p_mcp_entry/mcp_server_boot/mcp_server_boot.ts"
caller_line = 67
callee_symbol = "PreviewServer"
callee_site = "mcp_preview_serve"
bond_id = "edge_mcp_server_boot_to_mcp_preview_serve"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_mcp_entry/mcp_preview_serve/mcp_preview_serve.ts"
target_start_line = 20
target_end_line = 20

[[edges]]
edge_id = "e004"
caller_symbol = "bootServer"
caller_file = "impl/p_mcp_entry/mcp_server_boot/mcp_server_boot.ts"
caller_line = 69
callee_symbol = "startPreviewServer"
callee_site = "mcp_preview_serve"
bond_id = "edge_mcp_server_boot_to_mcp_preview_serve"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_mcp_entry/mcp_preview_serve/mcp_preview_serve.ts"
target_start_line = 149
target_end_line = 436

[[edges]]
edge_id = "e005"
caller_symbol = "bootServer"
caller_file = "impl/p_mcp_entry/mcp_server_boot/mcp_server_boot.ts"
caller_line = 75
callee_symbol = "EntryContext"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_mcp_entry"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 212
target_end_line = 220

[[edges]]
edge_id = "e006"
caller_symbol = "bootServer"
caller_file = "impl/p_mcp_entry/mcp_server_boot/mcp_server_boot.ts"
caller_line = 77
callee_symbol = "registerResources"
callee_site = "mcp_resource_serve"
bond_id = "edge_mcp_server_boot_to_mcp_resource_serve"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_mcp_entry/mcp_resource_serve/mcp_resource_serve.ts"
target_start_line = 27
target_end_line = 157

[[edges]]
edge_id = "e007"
caller_symbol = "bootServer"
caller_file = "impl/p_mcp_entry/mcp_server_boot/mcp_server_boot.ts"
caller_line = 78
callee_symbol = "registerTools"
callee_site = "mcp_tool_dispatch"
bond_id = "edge_mcp_server_boot_to_mcp_tool_dispatch"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_mcp_entry/mcp_tool_dispatch/mcp_tool_dispatch.ts"
target_start_line = 74
target_end_line = 388

[[edges]]
edge_id = "e008"
caller_symbol = "bootServer"
caller_file = "impl/p_mcp_entry/mcp_server_boot/mcp_server_boot.ts"
caller_line = 79
callee_symbol = "registerPrompts"
callee_site = "mcp_prompt_serve"
bond_id = "edge_mcp_server_boot_to_mcp_prompt_serve"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_mcp_entry/mcp_prompt_serve/mcp_prompt_serve.ts"
target_start_line = 31
target_end_line = 51
