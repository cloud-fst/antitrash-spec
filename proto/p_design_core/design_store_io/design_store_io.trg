[header]
schema_version = "2.0"
trg_id = "trg_design_store_io_001"
rg_ref = "proto/p_design_core/design_store_io/design_store_io.rg"
site_id = "design_store_io"
law_rank = 0
lang = "ts"
source_digest = "sha256:225d91857ed54dd5cb43852d8e0c7bf35819cf62badad3ae4af05ad70f5e17ce"

[[edges]]
edge_id = "e001"
caller_symbol = "createDesignStore"
caller_file = "impl/p_design_core/design_store_io/design_store_io.ts"
caller_line = 54
callee_symbol = "DesignStore"
callee_site = "design_core_port"
bond_id = "edge_design_store_io_to_design_core_port"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_design_core/design_core_port/design_core_port.ts"
target_start_line = 30
target_end_line = 43

[[edges]]
edge_id = "e002"
caller_symbol = "createDesignStore"
caller_file = "impl/p_design_core/design_store_io/design_store_io.ts"
caller_line = 56
callee_symbol = "ThemePairRecord"
callee_site = "ssot_design_schema"
bond_id = "ssot_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 41
target_end_line = 47

[[edges]]
edge_id = "e003"
caller_symbol = "createDesignStore"
caller_file = "impl/p_design_core/design_store_io/design_store_io.ts"
caller_line = 63
callee_symbol = "ThemePairRecord"
callee_site = "ssot_design_schema"
bond_id = "ssot_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 41
target_end_line = 47

[[edges]]
edge_id = "e004"
caller_symbol = "createDesignStore"
caller_file = "impl/p_design_core/design_store_io/design_store_io.ts"
caller_line = 65
callee_symbol = "ThemePairRecord"
callee_site = "ssot_design_schema"
bond_id = "ssot_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 41
target_end_line = 47

[[edges]]
edge_id = "e005"
caller_symbol = "createDesignStore"
caller_file = "impl/p_design_core/design_store_io/design_store_io.ts"
caller_line = 68
callee_symbol = "LayoutGridSpec"
callee_site = "ssot_design_schema"
bond_id = "ssot_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 57
target_end_line = 64

[[edges]]
edge_id = "e006"
caller_symbol = "createDesignStore"
caller_file = "impl/p_design_core/design_store_io/design_store_io.ts"
caller_line = 75
callee_symbol = "LayoutGridSpec"
callee_site = "ssot_design_schema"
bond_id = "ssot_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 57
target_end_line = 64

[[edges]]
edge_id = "e007"
caller_symbol = "createDesignStore"
caller_file = "impl/p_design_core/design_store_io/design_store_io.ts"
caller_line = 77
callee_symbol = "LayoutGridSpec"
callee_site = "ssot_design_schema"
bond_id = "ssot_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 57
target_end_line = 64

[[edges]]
edge_id = "e008"
caller_symbol = "createDesignStore"
caller_file = "impl/p_design_core/design_store_io/design_store_io.ts"
caller_line = 83
callee_symbol = "CssBundleManifestSpec"
callee_site = "ssot_design_schema"
bond_id = "ssot_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 89
target_end_line = 99

[[edges]]
edge_id = "e009"
caller_symbol = "createDesignStore"
caller_file = "impl/p_design_core/design_store_io/design_store_io.ts"
caller_line = 96
callee_symbol = "CssBundleManifestSpec"
callee_site = "ssot_design_schema"
bond_id = "ssot_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 89
target_end_line = 99

[[edges]]
edge_id = "e010"
caller_symbol = "createDesignStore"
caller_file = "impl/p_design_core/design_store_io/design_store_io.ts"
caller_line = 98
callee_symbol = "CssBundleManifestSpec"
callee_site = "ssot_design_schema"
bond_id = "ssot_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 89
target_end_line = 99

[[edges]]
edge_id = "e011"
caller_symbol = "createDesignStore"
caller_file = "impl/p_design_core/design_store_io/design_store_io.ts"
caller_line = 101
callee_symbol = "MaterialKitSpec"
callee_site = "ssot_design_schema"
bond_id = "ssot_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 109
target_end_line = 115

[[edges]]
edge_id = "e012"
caller_symbol = "createDesignStore"
caller_file = "impl/p_design_core/design_store_io/design_store_io.ts"
caller_line = 103
callee_symbol = "MaterialKitSpec"
callee_site = "ssot_design_schema"
bond_id = "ssot_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 109
target_end_line = 115
