[header]
schema_version = "2.0"
trg_id = "trg_design_layout_lint_001"
rg_ref = "proto/p_design_core/design_layout_lint/design_layout_lint.rg"
site_id = "design_layout_lint"
law_rank = 0
lang = "ts"
source_digest = "sha256:abeff6ec18ce046feb8dac202d179690280bb3858be8fed25dcc1dda655fe55f"

[[edges]]
edge_id = "e001"
caller_symbol = "lintLayoutGrid"
caller_file = "impl/p_design_core/design_layout_lint/design_layout_lint.ts"
caller_line = 13
callee_symbol = "SPACING_STEPS"
callee_site = "ssot_design_schema"
bond_id = "ssot_design_core"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e002"
caller_symbol = "proposeLayoutGrid"
caller_file = "impl/p_design_core/design_layout_lint/design_layout_lint.ts"
caller_line = 15
callee_symbol = "Zone"
callee_site = "ssot_axiom_schema"
bond_id = "ssot_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 51
target_end_line = 56

[[edges]]
edge_id = "e003"
caller_symbol = "proposeLayoutGrid"
caller_file = "impl/p_design_core/design_layout_lint/design_layout_lint.ts"
caller_line = 15
callee_symbol = "LayoutArchetype"
callee_site = "ssot_design_schema"
bond_id = "ssot_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 9
target_end_line = 9

[[edges]]
edge_id = "e004"
caller_symbol = "proposeLayoutGrid"
caller_file = "impl/p_design_core/design_layout_lint/design_layout_lint.ts"
caller_line = 23
callee_symbol = "Zone"
callee_site = "ssot_axiom_schema"
bond_id = "ssot_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 51
target_end_line = 56

[[edges]]
edge_id = "e005"
caller_symbol = "proposeLayoutGrid"
caller_file = "impl/p_design_core/design_layout_lint/design_layout_lint.ts"
caller_line = 23
callee_symbol = "LayoutArchetype"
callee_site = "ssot_design_schema"
bond_id = "ssot_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 9
target_end_line = 9

[[edges]]
edge_id = "e006"
caller_symbol = "proposeLayoutGrid"
caller_file = "impl/p_design_core/design_layout_lint/design_layout_lint.ts"
caller_line = 23
callee_symbol = "ZoneGeometry"
callee_site = "ssot_design_schema"
bond_id = "ssot_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 49
target_end_line = 55

[[edges]]
edge_id = "e007"
caller_symbol = "proposeLayoutGrid"
caller_file = "impl/p_design_core/design_layout_lint/design_layout_lint.ts"
caller_line = 26
callee_symbol = "SpacingStep"
callee_site = "ssot_design_schema"
bond_id = "ssot_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 2
target_end_line = 2

[[edges]]
edge_id = "e008"
caller_symbol = "proposeLayoutGrid"
caller_file = "impl/p_design_core/design_layout_lint/design_layout_lint.ts"
caller_line = 27
callee_symbol = "SpacingStep"
callee_site = "ssot_design_schema"
bond_id = "ssot_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 2
target_end_line = 2

[[edges]]
edge_id = "e009"
caller_symbol = "proposeLayoutGrid"
caller_file = "impl/p_design_core/design_layout_lint/design_layout_lint.ts"
caller_line = 39
callee_symbol = "LivingSpec"
callee_site = "ssot_axiom_schema"
bond_id = "ssot_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 160
target_end_line = 167

[[edges]]
edge_id = "e010"
caller_symbol = "proposeLayoutGrid"
caller_file = "impl/p_design_core/design_layout_lint/design_layout_lint.ts"
caller_line = 40
callee_symbol = "LayoutArchetype"
callee_site = "ssot_design_schema"
bond_id = "ssot_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 9
target_end_line = 9

[[edges]]
edge_id = "e011"
caller_symbol = "proposeLayoutGrid"
caller_file = "impl/p_design_core/design_layout_lint/design_layout_lint.ts"
caller_line = 42
callee_symbol = "LayoutGridSpec"
callee_site = "ssot_design_schema"
bond_id = "ssot_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 57
target_end_line = 64

[[edges]]
edge_id = "e012"
caller_symbol = "proposeLayoutGrid"
caller_file = "impl/p_design_core/design_layout_lint/design_layout_lint.ts"
caller_line = 43
callee_symbol = "ZoneGeometry"
callee_site = "ssot_design_schema"
bond_id = "ssot_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 49
target_end_line = 55

[[edges]]
edge_id = "e013"
caller_symbol = "proposeLayoutGrid"
caller_file = "impl/p_design_core/design_layout_lint/design_layout_lint.ts"
caller_line = 49
callee_symbol = "SPACING_STEPS"
callee_site = "ssot_design_schema"
bond_id = "ssot_design_core"
resolution = "explicit"
mechanism = "state_access"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 1
target_end_line = 1

[[edges]]
edge_id = "e014"
caller_symbol = "lintLayoutGrid"
caller_file = "impl/p_design_core/design_layout_lint/design_layout_lint.ts"
caller_line = 54
callee_symbol = "LayoutGridSpec"
callee_site = "ssot_design_schema"
bond_id = "ssot_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 57
target_end_line = 64

[[edges]]
edge_id = "e015"
caller_symbol = "lintLayoutGrid"
caller_file = "impl/p_design_core/design_layout_lint/design_layout_lint.ts"
caller_line = 54
callee_symbol = "LivingSpec"
callee_site = "ssot_axiom_schema"
bond_id = "ssot_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
target_start_line = 160
target_end_line = 167

[[edges]]
edge_id = "e016"
caller_symbol = "lintLayoutGrid"
caller_file = "impl/p_design_core/design_layout_lint/design_layout_lint.ts"
caller_line = 54
callee_symbol = "LayoutLintResult"
callee_site = "ssot_design_schema"
bond_id = "ssot_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 79
target_end_line = 82

[[edges]]
edge_id = "e017"
caller_symbol = "lintLayoutGrid"
caller_file = "impl/p_design_core/design_layout_lint/design_layout_lint.ts"
caller_line = 55
callee_symbol = "LayoutViolation"
callee_site = "ssot_design_schema"
bond_id = "ssot_design_core"
resolution = "explicit"
mechanism = "type_reference"
target_file = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
target_start_line = 66
target_end_line = 77
