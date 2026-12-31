[header]
schema_version = "2.0"
trg_id = "trg_mcp_core_project_001"
rg_ref = "proto/connectors/p_conn_mcp_entry_spec_core/mcp_core_project/mcp_core_project.rg"
site_id = "mcp_core_project"
law_rank = 0
lang = "ts"
source_digest = "sha256:3d6d48ff04ad63c9cb98232ff20356130724c7aaf7aa4eebe2a032b51a586815"

[[edges]]
edge_id = "e001"
caller_symbol = "ValidateSpecCall"
caller_file = "impl/connectors/p_conn_mcp_entry_spec_core/mcp_core_project/mcp_core_project.ts"
caller_line = 6
callee_symbol = "ValidateCall"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_conn_mcp_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 135
target_end_line = 138

[[edges]]
edge_id = "e002"
caller_symbol = "ValidateSpecReply"
caller_file = "impl/connectors/p_conn_mcp_entry_spec_core/mcp_core_project/mcp_core_project.ts"
caller_line = 7
callee_symbol = "ValidationResult"
callee_site = "ssot_rule_catalog"
bond_id = "ssot_conn_mcp_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_rule_catalog/ssot_rule_catalog.ts"
target_start_line = 51
target_end_line = 53

[[edges]]
edge_id = "e003"
caller_symbol = "GetAxiomCatalogReply"
caller_file = "impl/connectors/p_conn_mcp_entry_spec_core/mcp_core_project/mcp_core_project.ts"
caller_line = 9
callee_symbol = "AxiomCatalog"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_conn_mcp_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 140
target_end_line = 145

[[edges]]
edge_id = "e004"
caller_symbol = "GetPageCall"
caller_file = "impl/connectors/p_conn_mcp_entry_spec_core/mcp_core_project/mcp_core_project.ts"
caller_line = 10
callee_symbol = "PageRef"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_conn_mcp_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 91
target_end_line = 94

[[edges]]
edge_id = "e005"
caller_symbol = "GetPageReply"
caller_file = "impl/connectors/p_conn_mcp_entry_spec_core/mcp_core_project/mcp_core_project.ts"
caller_line = 11
callee_symbol = "ReadResult"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_conn_mcp_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 186
target_end_line = 186

[[edges]]
edge_id = "e006"
caller_symbol = "GetPageListReply"
caller_file = "impl/connectors/p_conn_mcp_entry_spec_core/mcp_core_project/mcp_core_project.ts"
caller_line = 13
callee_symbol = "ListResult"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_conn_mcp_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 188
target_end_line = 188

[[edges]]
edge_id = "e007"
caller_symbol = "RenderWireframeCall"
caller_file = "impl/connectors/p_conn_mcp_entry_spec_core/mcp_core_project/mcp_core_project.ts"
caller_line = 14
callee_symbol = "RenderCall"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_conn_mcp_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 147
target_end_line = 152

[[edges]]
edge_id = "e008"
caller_symbol = "RenderWireframeReply"
caller_file = "impl/connectors/p_conn_mcp_entry_spec_core/mcp_core_project/mcp_core_project.ts"
caller_line = 15
callee_symbol = "RenderResult"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_conn_mcp_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 154
target_end_line = 162

[[edges]]
edge_id = "e009"
caller_symbol = "CommitVersionCall"
caller_file = "impl/connectors/p_conn_mcp_entry_spec_core/mcp_core_project/mcp_core_project.ts"
caller_line = 16
callee_symbol = "CommitCall"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_conn_mcp_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 164
target_end_line = 170

[[edges]]
edge_id = "e010"
caller_symbol = "CommitVersionReply"
caller_file = "impl/connectors/p_conn_mcp_entry_spec_core/mcp_core_project/mcp_core_project.ts"
caller_line = 17
callee_symbol = "CommitResult"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_conn_mcp_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 182
target_end_line = 184
