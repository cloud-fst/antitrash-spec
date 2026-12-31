[header]
schema_version = "2.0"
trg_id = "trg_mcp_core_forward_001"
rg_ref = "proto/connectors/p_conn_mcp_entry_spec_core/mcp_core_forward/mcp_core_forward.rg"
site_id = "mcp_core_forward"
law_rank = 0
lang = "ts"
source_digest = "sha256:be17cb2db59086a6e5668907459e53d038cc6531600afa04fcb0ae82c892bae1"

[[edges]]
edge_id = "e001"
caller_symbol = "forwardValidateSpec"
caller_file = "impl/connectors/p_conn_mcp_entry_spec_core/mcp_core_forward/mcp_core_forward.ts"
caller_line = 6
callee_symbol = "ValidateSpecCall"
callee_site = "mcp_core_project"
bond_id = "edge_mcp_core_forward_to_mcp_core_project"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/connectors/p_conn_mcp_entry_spec_core/mcp_core_project/mcp_core_project.ts"
target_start_line = 6
target_end_line = 6

[[edges]]
edge_id = "e002"
caller_symbol = "forwardValidateSpec"
caller_file = "impl/connectors/p_conn_mcp_entry_spec_core/mcp_core_forward/mcp_core_forward.ts"
caller_line = 6
callee_symbol = "ValidateSpecReply"
callee_site = "mcp_core_project"
bond_id = "edge_mcp_core_forward_to_mcp_core_project"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/connectors/p_conn_mcp_entry_spec_core/mcp_core_project/mcp_core_project.ts"
target_start_line = 7
target_end_line = 7

[[edges]]
edge_id = "e003"
caller_symbol = "forwardValidateSpec"
caller_file = "impl/connectors/p_conn_mcp_entry_spec_core/mcp_core_forward/mcp_core_forward.ts"
caller_line = 7
callee_symbol = "validateSpec"
callee_site = "spec_plane_compose"
bond_id = "@P_conn_mcp_entry_spec_core"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_spec_core/spec_plane_compose/spec_plane_compose.ts"
target_start_line = 46
target_end_line = 46

[[edges]]
edge_id = "e004"
caller_symbol = "forwardGetAxiomCatalog"
caller_file = "impl/connectors/p_conn_mcp_entry_spec_core/mcp_core_forward/mcp_core_forward.ts"
caller_line = 10
callee_symbol = "GetAxiomCatalogReply"
callee_site = "mcp_core_project"
bond_id = "edge_mcp_core_forward_to_mcp_core_project"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/connectors/p_conn_mcp_entry_spec_core/mcp_core_project/mcp_core_project.ts"
target_start_line = 9
target_end_line = 9

[[edges]]
edge_id = "e005"
caller_symbol = "forwardGetAxiomCatalog"
caller_file = "impl/connectors/p_conn_mcp_entry_spec_core/mcp_core_forward/mcp_core_forward.ts"
caller_line = 11
callee_symbol = "getAxiomCatalog"
callee_site = "spec_plane_compose"
bond_id = "@P_conn_mcp_entry_spec_core"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_spec_core/spec_plane_compose/spec_plane_compose.ts"
target_start_line = 48
target_end_line = 50

[[edges]]
edge_id = "e006"
caller_symbol = "forwardGetPage"
caller_file = "impl/connectors/p_conn_mcp_entry_spec_core/mcp_core_forward/mcp_core_forward.ts"
caller_line = 14
callee_symbol = "GetPageCall"
callee_site = "mcp_core_project"
bond_id = "edge_mcp_core_forward_to_mcp_core_project"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/connectors/p_conn_mcp_entry_spec_core/mcp_core_project/mcp_core_project.ts"
target_start_line = 10
target_end_line = 10

[[edges]]
edge_id = "e007"
caller_symbol = "forwardGetPage"
caller_file = "impl/connectors/p_conn_mcp_entry_spec_core/mcp_core_forward/mcp_core_forward.ts"
caller_line = 14
callee_symbol = "GetPageReply"
callee_site = "mcp_core_project"
bond_id = "edge_mcp_core_forward_to_mcp_core_project"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/connectors/p_conn_mcp_entry_spec_core/mcp_core_project/mcp_core_project.ts"
target_start_line = 11
target_end_line = 11

[[edges]]
edge_id = "e008"
caller_symbol = "forwardGetPage"
caller_file = "impl/connectors/p_conn_mcp_entry_spec_core/mcp_core_forward/mcp_core_forward.ts"
caller_line = 15
callee_symbol = "getPage"
callee_site = "spec_plane_compose"
bond_id = "@P_conn_mcp_entry_spec_core"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_spec_core/spec_plane_compose/spec_plane_compose.ts"
target_start_line = 52
target_end_line = 57

[[edges]]
edge_id = "e009"
caller_symbol = "forwardGetPageList"
caller_file = "impl/connectors/p_conn_mcp_entry_spec_core/mcp_core_forward/mcp_core_forward.ts"
caller_line = 18
callee_symbol = "GetPageListCall"
callee_site = "mcp_core_project"
bond_id = "edge_mcp_core_forward_to_mcp_core_project"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/connectors/p_conn_mcp_entry_spec_core/mcp_core_project/mcp_core_project.ts"
target_start_line = 12
target_end_line = 12

[[edges]]
edge_id = "e010"
caller_symbol = "forwardGetPageList"
caller_file = "impl/connectors/p_conn_mcp_entry_spec_core/mcp_core_forward/mcp_core_forward.ts"
caller_line = 18
callee_symbol = "GetPageListReply"
callee_site = "mcp_core_project"
bond_id = "edge_mcp_core_forward_to_mcp_core_project"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/connectors/p_conn_mcp_entry_spec_core/mcp_core_project/mcp_core_project.ts"
target_start_line = 13
target_end_line = 13

[[edges]]
edge_id = "e011"
caller_symbol = "forwardGetPageList"
caller_file = "impl/connectors/p_conn_mcp_entry_spec_core/mcp_core_forward/mcp_core_forward.ts"
caller_line = 19
callee_symbol = "getPageList"
callee_site = "spec_plane_compose"
bond_id = "@P_conn_mcp_entry_spec_core"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_spec_core/spec_plane_compose/spec_plane_compose.ts"
target_start_line = 59
target_end_line = 61

[[edges]]
edge_id = "e012"
caller_symbol = "forwardRenderWireframe"
caller_file = "impl/connectors/p_conn_mcp_entry_spec_core/mcp_core_forward/mcp_core_forward.ts"
caller_line = 22
callee_symbol = "RenderWireframeCall"
callee_site = "mcp_core_project"
bond_id = "edge_mcp_core_forward_to_mcp_core_project"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/connectors/p_conn_mcp_entry_spec_core/mcp_core_project/mcp_core_project.ts"
target_start_line = 14
target_end_line = 14

[[edges]]
edge_id = "e013"
caller_symbol = "forwardRenderWireframe"
caller_file = "impl/connectors/p_conn_mcp_entry_spec_core/mcp_core_forward/mcp_core_forward.ts"
caller_line = 22
callee_symbol = "RenderWireframeReply"
callee_site = "mcp_core_project"
bond_id = "edge_mcp_core_forward_to_mcp_core_project"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/connectors/p_conn_mcp_entry_spec_core/mcp_core_project/mcp_core_project.ts"
target_start_line = 15
target_end_line = 15

[[edges]]
edge_id = "e014"
caller_symbol = "forwardRenderWireframe"
caller_file = "impl/connectors/p_conn_mcp_entry_spec_core/mcp_core_forward/mcp_core_forward.ts"
caller_line = 23
callee_symbol = "renderWireframe"
callee_site = "spec_plane_compose"
bond_id = "@P_conn_mcp_entry_spec_core"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_spec_core/spec_plane_compose/spec_plane_compose.ts"
target_start_line = 91
target_end_line = 110

[[edges]]
edge_id = "e015"
caller_symbol = "forwardCommitVersion"
caller_file = "impl/connectors/p_conn_mcp_entry_spec_core/mcp_core_forward/mcp_core_forward.ts"
caller_line = 26
callee_symbol = "CommitVersionCall"
callee_site = "mcp_core_project"
bond_id = "edge_mcp_core_forward_to_mcp_core_project"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/connectors/p_conn_mcp_entry_spec_core/mcp_core_project/mcp_core_project.ts"
target_start_line = 16
target_end_line = 16

[[edges]]
edge_id = "e016"
caller_symbol = "forwardCommitVersion"
caller_file = "impl/connectors/p_conn_mcp_entry_spec_core/mcp_core_forward/mcp_core_forward.ts"
caller_line = 26
callee_symbol = "CommitVersionReply"
callee_site = "mcp_core_project"
bond_id = "edge_mcp_core_forward_to_mcp_core_project"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/connectors/p_conn_mcp_entry_spec_core/mcp_core_project/mcp_core_project.ts"
target_start_line = 17
target_end_line = 17

[[edges]]
edge_id = "e017"
caller_symbol = "forwardCommitVersion"
caller_file = "impl/connectors/p_conn_mcp_entry_spec_core/mcp_core_forward/mcp_core_forward.ts"
caller_line = 27
callee_symbol = "commitVersion"
callee_site = "spec_plane_compose"
bond_id = "@P_conn_mcp_entry_spec_core"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_spec_core/spec_plane_compose/spec_plane_compose.ts"
target_start_line = 112
target_end_line = 135
