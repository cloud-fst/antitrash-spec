[header]
schema_version = "2.0"
trg_id = "trg_spec_store_read_001"
rg_ref = "proto/p_spec_core/spec_store_read/spec_store_read.rg"
site_id = "spec_store_read"
law_rank = 0
lang = "ts"
source_digest = "sha256:1a9081322ec3976596edbd04b8a38876569d1d5b011cd8101c5ae939344fbcf1"

[[edges]]
edge_id = "e001"
caller_symbol = "readCommitted"
caller_file = "impl/p_spec_core/spec_store_read/spec_store_read.ts"
caller_line = 10
callee_symbol = "fixture"
callee_site = "admin_shell_d12.spec"
bond_id = "edge_spec_store_read_to_spec_schema_bind"
resolution = "explicit"
mechanism = "static_data_bind"
target_file = "impl/p_spec_core/spec_store_read/admin_shell_d12.spec.json"
target_start_line = 1
target_end_line = 400

[[edges]]
edge_id = "e002"
caller_symbol = "readCommitted"
caller_file = "impl/p_spec_core/spec_store_read/spec_store_read.ts"
caller_line = 10
callee_symbol = "StoredLivingSpec"
callee_site = "spec_schema_bind"
bond_id = "edge_spec_store_read_to_spec_schema_bind"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_spec_core/spec_schema_bind/spec_schema_bind.ts"
target_start_line = 9
target_end_line = 9

[[edges]]
edge_id = "e003"
caller_symbol = "readCommitted"
caller_file = "impl/p_spec_core/spec_store_read/spec_store_read.ts"
caller_line = 36
callee_symbol = "JsonValue"
callee_site = "ssot_axiom_schema"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 3
target_end_line = 9

[[edges]]
edge_id = "e004"
caller_symbol = "readCommitted"
caller_file = "impl/p_spec_core/spec_store_read/spec_store_read.ts"
caller_line = 39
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
caller_symbol = "readCommitted"
caller_file = "impl/p_spec_core/spec_store_read/spec_store_read.ts"
caller_line = 45
callee_symbol = "StoredSpec"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 96
target_end_line = 101

[[edges]]
edge_id = "e006"
caller_symbol = "readCommitted"
caller_file = "impl/p_spec_core/spec_store_read/spec_store_read.ts"
caller_line = 51
callee_symbol = "LivingSpec"
callee_site = "ssot_axiom_schema"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 160
target_end_line = 167

[[edges]]
edge_id = "e007"
caller_symbol = "readCandidate"
caller_file = "impl/p_spec_core/spec_store_read/spec_store_read.ts"
caller_line = 57
callee_symbol = "CandidateRecord"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 113
target_end_line = 122

[[edges]]
edge_id = "e008"
caller_symbol = "readCandidate"
caller_file = "impl/p_spec_core/spec_store_read/spec_store_read.ts"
caller_line = 59
callee_symbol = "CandidateRecord"
callee_site = "ssot_mcp_contract"
bond_id = "ssot_spec_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
target_start_line = 113
target_end_line = 122
