[header]
schema_version = "2.0"
trg_id = "trg_design_core_port_001"
rg_ref = "proto/p_design_core/design_core_port/design_core_port.rg"
site_id = "design_core_port"
law_rank = 0
lang = "ts"
source_digest = "sha256:a479d572b63b9c3eb23acdca987af579c368dc5751fca93f2fc3bbe60d2823ba"

[[edges]]
edge_id = "e001"
caller_symbol = "CssCompileRequest"
caller_file = "impl/p_design_core/design_core_port/design_core_port.ts"
caller_line = 19
callee_symbol = "ThemePairRecord"
callee_site = "ssot_design_schema"
bond_id = "ssot_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 41
target_end_line = 47

[[edges]]
edge_id = "e002"
caller_symbol = "CssCompileRequest"
caller_file = "impl/p_design_core/design_core_port/design_core_port.ts"
caller_line = 20
callee_symbol = "LayoutGridSpec"
callee_site = "ssot_design_schema"
bond_id = "ssot_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 57
target_end_line = 64

[[edges]]
edge_id = "e003"
caller_symbol = "CssCompileOutput"
caller_file = "impl/p_design_core/design_core_port/design_core_port.ts"
caller_line = 26
callee_symbol = "CssBundleManifestSpec"
callee_site = "ssot_design_schema"
bond_id = "ssot_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 89
target_end_line = 99

[[edges]]
edge_id = "e004"
caller_symbol = "DesignStore"
caller_file = "impl/p_design_core/design_core_port/design_core_port.ts"
caller_line = 31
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
caller_symbol = "DesignStore"
caller_file = "impl/p_design_core/design_core_port/design_core_port.ts"
caller_line = 32
callee_symbol = "ThemePairRecord"
callee_site = "ssot_design_schema"
bond_id = "ssot_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 41
target_end_line = 47

[[edges]]
edge_id = "e006"
caller_symbol = "DesignStore"
caller_file = "impl/p_design_core/design_core_port/design_core_port.ts"
caller_line = 33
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
caller_symbol = "DesignStore"
caller_file = "impl/p_design_core/design_core_port/design_core_port.ts"
caller_line = 34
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
caller_symbol = "DesignStore"
caller_file = "impl/p_design_core/design_core_port/design_core_port.ts"
caller_line = 38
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
caller_symbol = "DesignStore"
caller_file = "impl/p_design_core/design_core_port/design_core_port.ts"
caller_line = 41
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
caller_symbol = "DesignStore"
caller_file = "impl/p_design_core/design_core_port/design_core_port.ts"
caller_line = 42
callee_symbol = "MaterialKitSpec"
callee_site = "ssot_design_schema"
bond_id = "ssot_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 109
target_end_line = 115

[[edges]]
edge_id = "e011"
caller_symbol = "DesignCoreFacade"
caller_file = "impl/p_design_core/design_core_port/design_core_port.ts"
caller_line = 46
callee_symbol = "GenerateThemeCall"
callee_site = "ssot_design_schema"
bond_id = "ssot_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 123
target_end_line = 128

[[edges]]
edge_id = "e012"
caller_symbol = "DesignCoreFacade"
caller_file = "impl/p_design_core/design_core_port/design_core_port.ts"
caller_line = 46
callee_symbol = "GenerateThemeResult"
callee_site = "ssot_design_schema"
bond_id = "ssot_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 143
target_end_line = 145

[[edges]]
edge_id = "e013"
caller_symbol = "DesignCoreFacade"
caller_file = "impl/p_design_core/design_core_port/design_core_port.ts"
caller_line = 47
callee_symbol = "ProposeLayoutCall"
callee_site = "ssot_design_schema"
bond_id = "ssot_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 130
target_end_line = 135

[[edges]]
edge_id = "e014"
caller_symbol = "DesignCoreFacade"
caller_file = "impl/p_design_core/design_core_port/design_core_port.ts"
caller_line = 47
callee_symbol = "ProposeLayoutResult"
callee_site = "ssot_design_schema"
bond_id = "ssot_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 147
target_end_line = 153

[[edges]]
edge_id = "e015"
caller_symbol = "DesignCoreFacade"
caller_file = "impl/p_design_core/design_core_port/design_core_port.ts"
caller_line = 48
callee_symbol = "CompileCssCall"
callee_site = "ssot_design_schema"
bond_id = "ssot_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 137
target_end_line = 141

[[edges]]
edge_id = "e016"
caller_symbol = "DesignCoreFacade"
caller_file = "impl/p_design_core/design_core_port/design_core_port.ts"
caller_line = 48
callee_symbol = "CompileCssResult"
callee_site = "ssot_design_schema"
bond_id = "ssot_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 155
target_end_line = 157

[[edges]]
edge_id = "e017"
caller_symbol = "DesignCoreFacade"
caller_file = "impl/p_design_core/design_core_port/design_core_port.ts"
caller_line = 49
callee_symbol = "ThemeReadResult"
callee_site = "ssot_design_schema"
bond_id = "ssot_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 159
target_end_line = 161

[[edges]]
edge_id = "e018"
caller_symbol = "DesignCoreFacade"
caller_file = "impl/p_design_core/design_core_port/design_core_port.ts"
caller_line = 50
callee_symbol = "LayoutReadResult"
callee_site = "ssot_design_schema"
bond_id = "ssot_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 163
target_end_line = 165

[[edges]]
edge_id = "e019"
caller_symbol = "DesignCoreFacade"
caller_file = "impl/p_design_core/design_core_port/design_core_port.ts"
caller_line = 51
callee_symbol = "CssReadResult"
callee_site = "ssot_design_schema"
bond_id = "ssot_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 167
target_end_line = 169

[[edges]]
edge_id = "e020"
caller_symbol = "DesignCoreFacade"
caller_file = "impl/p_design_core/design_core_port/design_core_port.ts"
caller_line = 52
callee_symbol = "KitReadResult"
callee_site = "ssot_design_schema"
bond_id = "ssot_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 171
target_end_line = 173
