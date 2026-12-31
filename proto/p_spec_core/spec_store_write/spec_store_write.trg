[header]
schema_version = "2.0"
trg_id = "trg_spec_store_write_001"
rg_ref = "proto/p_spec_core/spec_store_write/spec_store_write.rg"
site_id = "spec_store_write"
law_rank = 0
lang = "ts"
source_digest = "sha256:b31ccdb7601bc96cb628184692b6ebf311de6a49f54566777d78c6054871fa7c"

[[edges]]
edge_id = "e001"
caller_symbol = "writeCandidate"
caller_file = "impl/p_spec_core/spec_store_write/spec_store_write.ts"
caller_line = 17
callee_symbol = "CandidateRecord"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 113
target_end_line = 122

[[edges]]
edge_id = "e002"
caller_symbol = "writeCandidate"
caller_file = "impl/p_spec_core/spec_store_write/spec_store_write.ts"
caller_line = 18
callee_symbol = "storePaths"
callee_site = "spec_store_read"
bond_id = "edge_spec_store_write_to_spec_store_read"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_spec_core/spec_store_read/spec_store_read.ts"
target_start_line = 23
target_end_line = 34

[[edges]]
edge_id = "e003"
caller_symbol = "writeVersion"
caller_file = "impl/p_spec_core/spec_store_write/spec_store_write.ts"
caller_line = 26
callee_symbol = "StoredLivingSpec"
callee_site = "spec_schema_bind"
bond_id = "edge_spec_store_write_to_spec_schema_bind"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_spec_core/spec_schema_bind/spec_schema_bind.ts"
target_start_line = 9
target_end_line = 9

[[edges]]
edge_id = "e004"
caller_symbol = "writeVersion"
caller_file = "impl/p_spec_core/spec_store_write/spec_store_write.ts"
caller_line = 26
callee_symbol = "HandoffDiff"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 172
target_end_line = 180

[[edges]]
edge_id = "e005"
caller_symbol = "writeVersion"
caller_file = "impl/p_spec_core/spec_store_write/spec_store_write.ts"
caller_line = 27
callee_symbol = "storePaths"
callee_site = "spec_store_read"
bond_id = "edge_spec_store_write_to_spec_store_read"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_spec_core/spec_store_read/spec_store_read.ts"
target_start_line = 23
target_end_line = 34

[[edges]]
edge_id = "e006"
caller_symbol = "writeVersion"
caller_file = "impl/p_spec_core/spec_store_write/spec_store_write.ts"
caller_line = 29
callee_symbol = "SpecStoreError"
callee_site = "spec_store_read"
bond_id = "edge_spec_store_write_to_spec_store_read"
resolution = "explicit"
mechanism = "direct_call"
target_file = "impl/p_spec_core/spec_store_read/spec_store_read.ts"
target_start_line = 13
target_end_line = 21
