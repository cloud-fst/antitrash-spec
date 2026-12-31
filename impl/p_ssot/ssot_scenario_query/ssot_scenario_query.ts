export const SCENARIO_CATEGORIES = [
  "nng",
  "baymard",
  "carbon",
  "walkthrough",
  "combinatorial",
] as const;

export type ScenarioCategory = (typeof SCENARIO_CATEGORIES)[number];

export const SCENARIO_QUERY_CATEGORIES = [
  ...SCENARIO_CATEGORIES,
  "all",
] as const;

export type ScenarioQueryCategory = (typeof SCENARIO_QUERY_CATEGORIES)[number];

export const DEFAULT_MAX_SCENARIOS = 8 as const;
export const HARD_MAX_SCENARIOS = 12 as const;

export const PAGE_TRAIT_KEYS = [
  "is_read_only",
  "has_write",
  "has_delete",
  "has_drawer",
  "has_filter",
  "has_pagination",
  "depends_on_store",
  "has_schema_evolution",
  "has_deny_policy",
] as const;

export type PageTraitKey = (typeof PAGE_TRAIT_KEYS)[number];

export interface PageTraits {
  readonly is_read_only: boolean;
  readonly has_write: boolean;
  readonly has_delete: boolean;
  readonly has_drawer: boolean;
  readonly has_filter: boolean;
  readonly has_pagination: boolean;
  readonly depends_on_store: boolean;
  readonly has_schema_evolution: boolean;
  readonly has_deny_policy: boolean;
}

export const GAP_KINDS = [
  "DEAD_END",
  "UNHANDLED_EDGE",
  "SILENT_FAIL",
  "STATE_LEAK",
] as const;

export type GapKind = (typeof GAP_KINDS)[number];

export interface ScenarioDimensions {
  readonly actors?: readonly string[];
  readonly actions?: readonly string[];
  readonly chaos?: readonly string[];
}

export interface ScenarioAxes {
  readonly actor: string;
  readonly action: string;
  readonly chaos: string;
  readonly guideline_ref: string;
}

export interface ScenarioQuery {
  readonly category: ScenarioQueryCategory;
  readonly dimensions?: ScenarioDimensions;
  readonly limit?: number;
  readonly page_traits?: PageTraits;
  readonly round_index?: number;
  readonly hotspot_zones?: readonly string[];
  readonly max_scenarios?: number;
}

export interface Scenario {
  readonly id: string;
  readonly category: ScenarioCategory;
  readonly risk_weight: number;
  readonly axes: ScenarioAxes;
  readonly precondition: string;
  readonly trigger: string;
  readonly expected_invariant: string;
  readonly common_trap: string;
  readonly gap_kind: GapKind;
}

export interface FactorItem {
  readonly id: string;
  readonly label: string;
  readonly required_traits: readonly PageTraitKey[];
  readonly excluded_traits: readonly PageTraitKey[];
  readonly risk_weight: number;
  readonly tags: readonly string[];
  readonly precondition_hint: string;
  readonly trigger_hint: string;
  readonly invariant_hint: string;
  readonly trap_hint: string;
  readonly gap_kind: GapKind;
}

export interface GuidelineLens {
  readonly id: string;
  readonly guideline_ref: string;
  readonly match_tags: readonly string[];
  readonly expected_invariant_hint: string;
  readonly common_trap_hint: string;
  readonly gap_kind: GapKind;
}

export interface RedlineRule {
  readonly id: string;
  readonly actor_id: string;
  readonly action_id: string;
  readonly chaos_id: string;
  readonly guideline_ref: string;
  readonly required_traits: readonly PageTraitKey[];
  readonly excluded_traits: readonly PageTraitKey[];
  readonly risk_weight: number;
  readonly tags: readonly string[];
  readonly zone_hints: readonly string[];
  readonly precondition: string;
  readonly trigger: string;
  readonly expected_invariant: string;
  readonly common_trap: string;
  readonly gap_kind: GapKind;
}

export interface CombinatorialMatrix {
  readonly actors: readonly FactorItem[];
  readonly actions: readonly FactorItem[];
  readonly chaos: readonly FactorItem[];
  readonly guideline_lenses: readonly GuidelineLens[];
  readonly redline_combinations: readonly RedlineRule[];
}

export interface StaticScenarioEntry {
  readonly id: string;
  readonly category: Exclude<ScenarioCategory, "combinatorial">;
  readonly risk_weight: number;
  readonly required_traits: readonly PageTraitKey[];
  readonly excluded_traits: readonly PageTraitKey[];
  readonly tags: readonly string[];
  readonly zone_hints: readonly string[];
  readonly axes: ScenarioAxes;
  readonly precondition: string;
  readonly trigger: string;
  readonly expected_invariant: string;
  readonly common_trap: string;
  readonly gap_kind: GapKind;
}
