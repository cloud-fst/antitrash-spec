[header]
schema_version = "2.0"
trg_id = "trg_orch_core_forward_001"
rg_ref = "proto/connectors/p_conn_orchestrator_spec_core/orch_core_forward/orch_core_forward.rg"
site_id = "orch_core_forward"
law_rank = 0
lang = "ts"
source_digest = "sha256:8da7a67f59374620ad42a50f0fb5350275506fc314d8d88f641a2fd18ce386fb"

[[edges]]
edge_id = "e001"
caller_symbol = "forwardValidateSpec"
caller_file = "impl/connectors/p_conn_orchestrator_spec_core/orch_core_forward/orch_core_forward.ts"
caller_line = 6
callee_symbol = "ValidateSpecCall"
callee_site = "orch_core_project"
bond_id = "edge_orch_core_forward_to_orch_core_project"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/connectors/p_conn_orchestrator_spec_core/orch_core_project/orch_core_project.ts"
target_start_line = 6
target_end_line = 6

[[edges]]
edge_id = "e002"
caller_symbol = "forwardValidateSpec"
caller_file = "impl/connectors/p_conn_orchestrator_spec_core/orch_core_forward/orch_core_forward.ts"
caller_line = 6
callee_symbol = "ValidateSpecReply"
callee_site = "orch_core_project"
bond_id = "edge_orch_core_forward_to_orch_core_project"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/connectors/p_conn_orchestrator_spec_core/orch_core_project/orch_core_project.ts"
target_start_line = 7
target_end_line = 7

[[edges]]
edge_id = "e003"
caller_symbol = "forwardValidateSpec"
caller_file = "impl/connectors/p_conn_orchestrator_spec_core/orch_core_forward/orch_core_forward.ts"
caller_line = 7
callee_symbol = "validateSpec"
callee_site = "spec_plane_compose"
bond_id = "@P_conn_orchestrator_spec_core"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_spec_core/spec_plane_compose/spec_plane_compose.ts"
target_start_line = 46
target_end_line = 46

[[edges]]
edge_id = "e004"
caller_symbol = "forwardGetAxiomCatalog"
caller_file = "impl/connectors/p_conn_orchestrator_spec_core/orch_core_forward/orch_core_forward.ts"
caller_line = 10
callee_symbol = "GetAxiomCatalogReply"
callee_site = "orch_core_project"
bond_id = "edge_orch_core_forward_to_orch_core_project"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/connectors/p_conn_orchestrator_spec_core/orch_core_project/orch_core_project.ts"
target_start_line = 9
target_end_line = 9

[[edges]]
edge_id = "e005"
caller_symbol = "forwardGetAxiomCatalog"
caller_file = "impl/connectors/p_conn_orchestrator_spec_core/orch_core_forward/orch_core_forward.ts"
caller_line = 11
callee_symbol = "getAxiomCatalog"
callee_site = "spec_plane_compose"
bond_id = "@P_conn_orchestrator_spec_core"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_spec_core/spec_plane_compose/spec_plane_compose.ts"
target_start_line = 48
target_end_line = 50

[[edges]]
edge_id = "e006"
caller_symbol = "forwardGetPage"
caller_file = "impl/connectors/p_conn_orchestrator_spec_core/orch_core_forward/orch_core_forward.ts"
caller_line = 14
callee_symbol = "GetPageCall"
callee_site = "orch_core_project"
bond_id = "edge_orch_core_forward_to_orch_core_project"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/connectors/p_conn_orchestrator_spec_core/orch_core_project/orch_core_project.ts"
target_start_line = 10
target_end_line = 10

[[edges]]
edge_id = "e007"
caller_symbol = "forwardGetPage"
caller_file = "impl/connectors/p_conn_orchestrator_spec_core/orch_core_forward/orch_core_forward.ts"
caller_line = 14
callee_symbol = "GetPageReply"
callee_site = "orch_core_project"
bond_id = "edge_orch_core_forward_to_orch_core_project"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/connectors/p_conn_orchestrator_spec_core/orch_core_project/orch_core_project.ts"
target_start_line = 11
target_end_line = 11

[[edges]]
edge_id = "e008"
caller_symbol = "forwardGetPage"
caller_file = "impl/connectors/p_conn_orchestrator_spec_core/orch_core_forward/orch_core_forward.ts"
caller_line = 15
callee_symbol = "getPage"
callee_site = "spec_plane_compose"
bond_id = "@P_conn_orchestrator_spec_core"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_spec_core/spec_plane_compose/spec_plane_compose.ts"
target_start_line = 52
target_end_line = 57

[[edges]]
edge_id = "e009"
caller_symbol = "forwardSaveCandidate"
caller_file = "impl/connectors/p_conn_orchestrator_spec_core/orch_core_forward/orch_core_forward.ts"
caller_line = 18
callee_symbol = "SaveCandidateCall"
callee_site = "orch_core_project"
bond_id = "edge_orch_core_forward_to_orch_core_project"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/connectors/p_conn_orchestrator_spec_core/orch_core_project/orch_core_project.ts"
target_start_line = 12
target_end_line = 12

[[edges]]
edge_id = "e010"
caller_symbol = "forwardSaveCandidate"
caller_file = "impl/connectors/p_conn_orchestrator_spec_core/orch_core_forward/orch_core_forward.ts"
caller_line = 18
callee_symbol = "SaveCandidateReply"
callee_site = "orch_core_project"
bond_id = "edge_orch_core_forward_to_orch_core_project"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/connectors/p_conn_orchestrator_spec_core/orch_core_project/orch_core_project.ts"
target_start_line = 13
target_end_line = 13

[[edges]]
edge_id = "e011"
caller_symbol = "forwardSaveCandidate"
caller_file = "impl/connectors/p_conn_orchestrator_spec_core/orch_core_forward/orch_core_forward.ts"
caller_line = 19
callee_symbol = "saveCandidate"
callee_site = "spec_plane_compose"
bond_id = "@P_conn_orchestrator_spec_core"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_spec_core/spec_plane_compose/spec_plane_compose.ts"
target_start_line = 67
target_end_line = 89

[[edges]]
edge_id = "e012"
caller_symbol = "forwardDiffSpecs"
caller_file = "impl/connectors/p_conn_orchestrator_spec_core/orch_core_forward/orch_core_forward.ts"
caller_line = 22
callee_symbol = "DiffSpecsCall"
callee_site = "orch_core_project"
bond_id = "edge_orch_core_forward_to_orch_core_project"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/connectors/p_conn_orchestrator_spec_core/orch_core_project/orch_core_project.ts"
target_start_line = 14
target_end_line = 14

[[edges]]
edge_id = "e013"
caller_symbol = "forwardDiffSpecs"
caller_file = "impl/connectors/p_conn_orchestrator_spec_core/orch_core_forward/orch_core_forward.ts"
caller_line = 22
callee_symbol = "DiffSpecsReply"
callee_site = "orch_core_project"
bond_id = "edge_orch_core_forward_to_orch_core_project"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/connectors/p_conn_orchestrator_spec_core/orch_core_project/orch_core_project.ts"
target_start_line = 15
target_end_line = 15

[[edges]]
edge_id = "e014"
caller_symbol = "forwardDiffSpecs"
caller_file = "impl/connectors/p_conn_orchestrator_spec_core/orch_core_forward/orch_core_forward.ts"
caller_line = 23
callee_symbol = "diffSpecs"
callee_site = "spec_plane_compose"
bond_id = "@P_conn_orchestrator_spec_core"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_spec_core/spec_plane_compose/spec_plane_compose.ts"
target_start_line = 63
target_end_line = 65
