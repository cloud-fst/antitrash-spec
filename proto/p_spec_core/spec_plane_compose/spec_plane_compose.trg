[header]
schema_version = "2.0"
trg_id = "trg_spec_plane_compose_001"
rg_ref = "proto/p_spec_core/spec_plane_compose/spec_plane_compose.rg"
site_id = "spec_plane_compose"
law_rank = 0
lang = "ts"
source_digest = "sha256:19f79d85bf3d21bf3c4c39ced6ec48ee4b66c180e4528ca6ee787daadec4881b"

[[edges]]
edge_id = "e001"
caller_symbol = "validateSpec"
caller_file = "impl/p_spec_core/spec_plane_compose/spec_plane_compose.ts"
caller_line = 32
callee_symbol = "DomainPackRegistry"
callee_site = "spec_pack_port"
bond_id = "edge_spec_plane_compose_to_spec_pack_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_spec_core/spec_pack_port/spec_pack_port.ts"
target_start_line = 21
target_end_line = 21

[[edges]]
edge_id = "e002"
caller_symbol = "validateSpec"
caller_file = "impl/p_spec_core/spec_plane_compose/spec_plane_compose.ts"
caller_line = 32
callee_symbol = "IAM_AUTHZ_PACK"
callee_site = "spec_pack_iam"
bond_id = "edge_spec_plane_compose_to_spec_pack_iam"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_spec_core/spec_pack_iam/spec_pack_iam.ts"
target_start_line = 71
target_end_line = 80

[[edges]]
edge_id = "e003"
caller_symbol = "commitVersion"
caller_file = "impl/p_spec_core/spec_plane_compose/spec_plane_compose.ts"
caller_line = 34
callee_symbol = "LivingSpec"
callee_site = "ssot_axiom_schema"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 160
target_end_line = 167

[[edges]]
edge_id = "e004"
caller_symbol = "commitVersion"
caller_file = "impl/p_spec_core/spec_plane_compose/spec_plane_compose.ts"
caller_line = 34
callee_symbol = "JsonValue"
callee_site = "ssot_axiom_schema"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 3
target_end_line = 9

[[edges]]
edge_id = "e005"
caller_symbol = "getPage"
caller_file = "impl/p_spec_core/spec_plane_compose/spec_plane_compose.ts"
caller_line = 35
callee_symbol = "Violation"
callee_site = "ssot_rule_catalog"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_rule_catalog/ssot_rule_catalog.ts"
target_start_line = 45
target_end_line = 49

[[edges]]
edge_id = "e006"
caller_symbol = "getPage"
caller_file = "impl/p_spec_core/spec_plane_compose/spec_plane_compose.ts"
caller_line = 35
callee_symbol = "Failure"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 39
target_end_line = 44

[[edges]]
edge_id = "e007"
caller_symbol = "getPage"
caller_file = "impl/p_spec_core/spec_plane_compose/spec_plane_compose.ts"
caller_line = 37
callee_symbol = "Failure"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 39
target_end_line = 44

[[edges]]
edge_id = "e008"
caller_symbol = "getPage"
caller_file = "impl/p_spec_core/spec_plane_compose/spec_plane_compose.ts"
caller_line = 41
callee_symbol = "SpecStoreError"
callee_site = "spec_store_read"
bond_id = "edge_spec_plane_compose_to_spec_store_read"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_spec_core/spec_store_read/spec_store_read.ts"
target_start_line = 13
target_end_line = 21

[[edges]]
edge_id = "e009"
caller_symbol = "validateSpec"
caller_file = "impl/p_spec_core/spec_plane_compose/spec_plane_compose.ts"
caller_line = 46
callee_symbol = "ValidateSpec"
callee_site = "spec_schema_bind"
bond_id = "edge_spec_plane_compose_to_spec_schema_bind"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_spec_core/spec_schema_bind/spec_schema_bind.ts"
target_start_line = 6
target_end_line = 6

[[edges]]
edge_id = "e010"
caller_symbol = "validateSpec"
caller_file = "impl/p_spec_core/spec_plane_compose/spec_plane_compose.ts"
caller_line = 46
callee_symbol = "ValidationResult"
callee_site = "ssot_rule_catalog"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_rule_catalog/ssot_rule_catalog.ts"
target_start_line = 51
target_end_line = 53

[[edges]]
edge_id = "e011"
caller_symbol = "validateSpec"
caller_file = "impl/p_spec_core/spec_plane_compose/spec_plane_compose.ts"
caller_line = 46
callee_symbol = "runJudge"
callee_site = "spec_axiom_validate"
bond_id = "edge_spec_plane_compose_to_spec_axiom_validate"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_spec_core/spec_axiom_validate/spec_axiom_validate.ts"
target_start_line = 338
target_end_line = 352

[[edges]]
edge_id = "e012"
caller_symbol = "getAxiomCatalog"
caller_file = "impl/p_spec_core/spec_plane_compose/spec_plane_compose.ts"
caller_line = 48
callee_symbol = "AxiomCatalog"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 140
target_end_line = 145

[[edges]]
edge_id = "e013"
caller_symbol = "getAxiomCatalog"
caller_file = "impl/p_spec_core/spec_plane_compose/spec_plane_compose.ts"
caller_line = 49
callee_symbol = "describeAxioms"
callee_site = "spec_axiom_validate"
bond_id = "edge_spec_plane_compose_to_spec_axiom_validate"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_spec_core/spec_axiom_validate/spec_axiom_validate.ts"
target_start_line = 359
target_end_line = 374

[[edges]]
edge_id = "e014"
caller_symbol = "getPage"
caller_file = "impl/p_spec_core/spec_plane_compose/spec_plane_compose.ts"
caller_line = 52
callee_symbol = "PageRef"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 91
target_end_line = 94

[[edges]]
edge_id = "e015"
caller_symbol = "getPage"
caller_file = "impl/p_spec_core/spec_plane_compose/spec_plane_compose.ts"
caller_line = 52
callee_symbol = "ReadResult"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 186
target_end_line = 186

[[edges]]
edge_id = "e016"
caller_symbol = "getPage"
caller_file = "impl/p_spec_core/spec_plane_compose/spec_plane_compose.ts"
caller_line = 53
callee_symbol = "ReadResult"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 186
target_end_line = 186

[[edges]]
edge_id = "e017"
caller_symbol = "getPage"
caller_file = "impl/p_spec_core/spec_plane_compose/spec_plane_compose.ts"
caller_line = 54
callee_symbol = "readCommitted"
callee_site = "spec_store_read"
bond_id = "edge_spec_plane_compose_to_spec_store_read"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_spec_core/spec_store_read/spec_store_read.ts"
target_start_line = 45
target_end_line = 55

[[edges]]
edge_id = "e018"
caller_symbol = "getPageList"
caller_file = "impl/p_spec_core/spec_plane_compose/spec_plane_compose.ts"
caller_line = 59
callee_symbol = "ListResult"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 188
target_end_line = 188

[[edges]]
edge_id = "e019"
caller_symbol = "getPageList"
caller_file = "impl/p_spec_core/spec_plane_compose/spec_plane_compose.ts"
caller_line = 60
callee_symbol = "listPages"
callee_site = "spec_store_read"
bond_id = "edge_spec_plane_compose_to_spec_store_read"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_spec_core/spec_store_read/spec_store_read.ts"
target_start_line = 62
target_end_line = 66

[[edges]]
edge_id = "e020"
caller_symbol = "diffSpecs"
caller_file = "impl/p_spec_core/spec_plane_compose/spec_plane_compose.ts"
caller_line = 63
callee_symbol = "DiffCall"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 62
target_end_line = 66

[[edges]]
edge_id = "e021"
caller_symbol = "diffSpecs"
caller_file = "impl/p_spec_core/spec_plane_compose/spec_plane_compose.ts"
caller_line = 63
callee_symbol = "SpecDiff"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 53
target_end_line = 59

[[edges]]
edge_id = "e022"
caller_symbol = "diffSpecs"
caller_file = "impl/p_spec_core/spec_plane_compose/spec_plane_compose.ts"
caller_line = 64
callee_symbol = "computeStructuralDiff"
callee_site = "spec_diff_compute"
bond_id = "edge_spec_plane_compose_to_spec_diff_compute"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_spec_core/spec_diff_compute/spec_diff_compute.ts"
target_start_line = 88
target_end_line = 100

[[edges]]
edge_id = "e023"
caller_symbol = "saveCandidate"
caller_file = "impl/p_spec_core/spec_plane_compose/spec_plane_compose.ts"
caller_line = 67
callee_symbol = "CandidateInput"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 103
target_end_line = 111

[[edges]]
edge_id = "e024"
caller_symbol = "saveCandidate"
caller_file = "impl/p_spec_core/spec_plane_compose/spec_plane_compose.ts"
caller_line = 67
callee_symbol = "SaveResult"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 187
target_end_line = 187

[[edges]]
edge_id = "e025"
caller_symbol = "saveCandidate"
caller_file = "impl/p_spec_core/spec_plane_compose/spec_plane_compose.ts"
caller_line = 68
callee_symbol = "SaveResult"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 187
target_end_line = 187

[[edges]]
edge_id = "e026"
caller_symbol = "saveCandidate"
caller_file = "impl/p_spec_core/spec_plane_compose/spec_plane_compose.ts"
caller_line = 71
callee_symbol = "LivingSpec"
callee_site = "ssot_axiom_schema"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 160
target_end_line = 167

[[edges]]
edge_id = "e027"
caller_symbol = "saveCandidate"
caller_file = "impl/p_spec_core/spec_plane_compose/spec_plane_compose.ts"
caller_line = 73
callee_symbol = "readCommitted"
callee_site = "spec_store_read"
bond_id = "edge_spec_plane_compose_to_spec_store_read"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_spec_core/spec_store_read/spec_store_read.ts"
target_start_line = 45
target_end_line = 55

[[edges]]
edge_id = "e028"
caller_symbol = "saveCandidate"
caller_file = "impl/p_spec_core/spec_plane_compose/spec_plane_compose.ts"
caller_line = 80
callee_symbol = "computeDiff"
callee_site = "spec_diff_compute"
bond_id = "edge_spec_plane_compose_to_spec_diff_compute"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_spec_core/spec_diff_compute/spec_diff_compute.ts"
target_start_line = 102
target_end_line = 104

[[edges]]
edge_id = "e029"
caller_symbol = "saveCandidate"
caller_file = "impl/p_spec_core/spec_plane_compose/spec_plane_compose.ts"
caller_line = 85
callee_symbol = "CandidateRecord"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 113
target_end_line = 122

[[edges]]
edge_id = "e030"
caller_symbol = "saveCandidate"
caller_file = "impl/p_spec_core/spec_plane_compose/spec_plane_compose.ts"
caller_line = 86
callee_symbol = "writeCandidate"
callee_site = "spec_store_write"
bond_id = "edge_spec_plane_compose_to_spec_store_write"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_spec_core/spec_store_write/spec_store_write.ts"
target_start_line = 17
target_end_line = 23

[[edges]]
edge_id = "e031"
caller_symbol = "renderWireframe"
caller_file = "impl/p_spec_core/spec_plane_compose/spec_plane_compose.ts"
caller_line = 91
callee_symbol = "RenderCall"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 147
target_end_line = 152

[[edges]]
edge_id = "e032"
caller_symbol = "renderWireframe"
caller_file = "impl/p_spec_core/spec_plane_compose/spec_plane_compose.ts"
caller_line = 91
callee_symbol = "RenderResult"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 154
target_end_line = 162

[[edges]]
edge_id = "e033"
caller_symbol = "renderWireframe"
caller_file = "impl/p_spec_core/spec_plane_compose/spec_plane_compose.ts"
caller_line = 92
callee_symbol = "RenderResult"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 154
target_end_line = 162

[[edges]]
edge_id = "e034"
caller_symbol = "renderWireframe"
caller_file = "impl/p_spec_core/spec_plane_compose/spec_plane_compose.ts"
caller_line = 93
callee_symbol = "readCommitted"
callee_site = "spec_store_read"
bond_id = "edge_spec_plane_compose_to_spec_store_read"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_spec_core/spec_store_read/spec_store_read.ts"
target_start_line = 45
target_end_line = 55

[[edges]]
edge_id = "e035"
caller_symbol = "renderWireframe"
caller_file = "impl/p_spec_core/spec_plane_compose/spec_plane_compose.ts"
caller_line = 95
callee_symbol = "parseSpec"
callee_site = "spec_axiom_validate"
bond_id = "edge_spec_plane_compose_to_spec_axiom_validate"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_spec_core/spec_axiom_validate/spec_axiom_validate.ts"
target_start_line = 355
target_end_line = 357

[[edges]]
edge_id = "e036"
caller_symbol = "renderWireframe"
caller_file = "impl/p_spec_core/spec_plane_compose/spec_plane_compose.ts"
caller_line = 98
callee_symbol = "compileWireframe"
callee_site = "spec_wireframe_compile"
bond_id = "edge_spec_plane_compose_to_spec_wireframe_compile"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_spec_core/spec_wireframe_compile/spec_wireframe_compile.ts"
target_start_line = 73
target_end_line = 141

[[edges]]
edge_id = "e037"
caller_symbol = "renderWireframe"
caller_file = "impl/p_spec_core/spec_plane_compose/spec_plane_compose.ts"
caller_line = 98
callee_symbol = "computeDiff"
callee_site = "spec_diff_compute"
bond_id = "edge_spec_plane_compose_to_spec_diff_compute"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_spec_core/spec_diff_compute/spec_diff_compute.ts"
target_start_line = 102
target_end_line = 104

[[edges]]
edge_id = "e038"
caller_symbol = "renderWireframe"
caller_file = "impl/p_spec_core/spec_plane_compose/spec_plane_compose.ts"
caller_line = 101
callee_symbol = "readCandidate"
callee_site = "spec_store_read"
bond_id = "edge_spec_plane_compose_to_spec_store_read"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_spec_core/spec_store_read/spec_store_read.ts"
target_start_line = 57
target_end_line = 60

[[edges]]
edge_id = "e039"
caller_symbol = "renderWireframe"
caller_file = "impl/p_spec_core/spec_plane_compose/spec_plane_compose.ts"
caller_line = 103
callee_symbol = "compileWireframe"
callee_site = "spec_wireframe_compile"
bond_id = "edge_spec_plane_compose_to_spec_wireframe_compile"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_spec_core/spec_wireframe_compile/spec_wireframe_compile.ts"
target_start_line = 73
target_end_line = 141

[[edges]]
edge_id = "e040"
caller_symbol = "renderWireframe"
caller_file = "impl/p_spec_core/spec_plane_compose/spec_plane_compose.ts"
caller_line = 108
callee_symbol = "compileWireframe"
callee_site = "spec_wireframe_compile"
bond_id = "edge_spec_plane_compose_to_spec_wireframe_compile"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_spec_core/spec_wireframe_compile/spec_wireframe_compile.ts"
target_start_line = 73
target_end_line = 141

[[edges]]
edge_id = "e041"
caller_symbol = "commitVersion"
caller_file = "impl/p_spec_core/spec_plane_compose/spec_plane_compose.ts"
caller_line = 112
callee_symbol = "CommitCall"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 164
target_end_line = 170

[[edges]]
edge_id = "e042"
caller_symbol = "commitVersion"
caller_file = "impl/p_spec_core/spec_plane_compose/spec_plane_compose.ts"
caller_line = 112
callee_symbol = "CommitResult"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 182
target_end_line = 184

[[edges]]
edge_id = "e043"
caller_symbol = "commitVersion"
caller_file = "impl/p_spec_core/spec_plane_compose/spec_plane_compose.ts"
caller_line = 113
callee_symbol = "CommitResult"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 182
target_end_line = 184

[[edges]]
edge_id = "e044"
caller_symbol = "commitVersion"
caller_file = "impl/p_spec_core/spec_plane_compose/spec_plane_compose.ts"
caller_line = 114
callee_symbol = "readCandidate"
callee_site = "spec_store_read"
bond_id = "edge_spec_plane_compose_to_spec_store_read"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_spec_core/spec_store_read/spec_store_read.ts"
target_start_line = 57
target_end_line = 60

[[edges]]
edge_id = "e045"
caller_symbol = "commitVersion"
caller_file = "impl/p_spec_core/spec_plane_compose/spec_plane_compose.ts"
caller_line = 119
callee_symbol = "readCommitted"
callee_site = "spec_store_read"
bond_id = "edge_spec_plane_compose_to_spec_store_read"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_spec_core/spec_store_read/spec_store_read.ts"
target_start_line = 45
target_end_line = 55

[[edges]]
edge_id = "e046"
caller_symbol = "commitVersion"
caller_file = "impl/p_spec_core/spec_plane_compose/spec_plane_compose.ts"
caller_line = 123
callee_symbol = "HandoffDiff"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 172
target_end_line = 180

[[edges]]
edge_id = "e047"
caller_symbol = "commitVersion"
caller_file = "impl/p_spec_core/spec_plane_compose/spec_plane_compose.ts"
caller_line = 132
callee_symbol = "writeVersion"
callee_site = "spec_store_write"
bond_id = "edge_spec_plane_compose_to_spec_store_write"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_spec_core/spec_store_write/spec_store_write.ts"
target_start_line = 26
target_end_line = 39
