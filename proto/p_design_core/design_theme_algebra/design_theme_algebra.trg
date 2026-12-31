[header]
schema_version = "2.0"
trg_id = "trg_design_theme_algebra_001"
rg_ref = "proto/p_design_core/design_theme_algebra/design_theme_algebra.rg"
site_id = "design_theme_algebra"
law_rank = 0
lang = "ts"
source_digest = "sha256:ce9ef02612f2d2fb58d1d9a4c0626bf23af266ef324f459b7a1a236a3d88d954"

[[edges]]
edge_id = "e001"
caller_symbol = "generateThemePair"
caller_file = "impl/p_design_core/design_theme_algebra/design_theme_algebra.ts"
caller_line = 99
callee_symbol = "ThemeMode"
callee_site = "ssot_design_schema"
bond_id = "ssot_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 12
target_end_line = 12

[[edges]]
edge_id = "e002"
caller_symbol = "generateThemePair"
caller_file = "impl/p_design_core/design_theme_algebra/design_theme_algebra.ts"
caller_line = 99
callee_symbol = "ThemeTokenSpec"
callee_site = "ssot_design_schema"
bond_id = "ssot_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 32
target_end_line = 39

[[edges]]
edge_id = "e003"
caller_symbol = "generateThemePair"
caller_file = "impl/p_design_core/design_theme_algebra/design_theme_algebra.ts"
caller_line = 125
callee_symbol = "ThemeSemanticRoles"
callee_site = "ssot_design_schema"
bond_id = "ssot_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 14
target_end_line = 24

[[edges]]
edge_id = "e004"
caller_symbol = "generateThemePair"
caller_file = "impl/p_design_core/design_theme_algebra/design_theme_algebra.ts"
caller_line = 179
callee_symbol = "ThemePairRecord"
callee_site = "ssot_design_schema"
bond_id = "ssot_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 41
target_end_line = 47
