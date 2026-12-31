/** Inert shapes of the five orthogonal wireframe axioms. */

export type JsonValue =
  | string
  | number
  | boolean
  | null
  | readonly JsonValue[]
  | { readonly [key: string]: JsonValue };

export const ZONE_COMPONENTS = [
  "sidebar",
  "topbar",
  "toolbar",
  "filter_bar",
  "data_table",
  "detail_panel",
  "form_panel",
  "summary_cards",
  "tabs",
  "overlay_drawer",
  "overlay_modal",
] as const;
export type ZoneComponent = (typeof ZONE_COMPONENTS)[number];

export const ELEMENT_KINDS = [
  "heading",
  "text",
  "input",
  "select",
  "button",
  "link",
  "table",
  "badge",
  "skeleton",
  "notice",
] as const;
export type ElementKind = (typeof ELEMENT_KINDS)[number];

export const DISCRETE_STATES = ["loading", "empty", "ready", "error_denied", "error_unavailable"] as const;
export type DiscreteState = (typeof DISCRETE_STATES)[number];

export type ZoneElement = {
  readonly element_id: string;
  readonly kind: ElementKind;
  readonly label: string;
  readonly field_key?: string;
  readonly trigger_id?: string;
};

export type Zone = {
  readonly zone_id: string;
  readonly component: ZoneComponent;
  readonly label: string;
  readonly elements: readonly ZoneElement[];
};

export type SpatialTopologySpec = {
  readonly page_id: string;
  readonly title: string;
  readonly route_pattern: string;
  readonly inherits_base_shell: boolean;
  readonly zones: readonly Zone[];
};

export type ValidationRule = {
  readonly kind: "required" | "pattern" | "length" | "range" | "enum";
  readonly constraint: string;
};

export type DictionaryField = {
  readonly field_key: string;
  readonly zone_id: string;
  readonly access_mode: "read" | "write";
  readonly cap_code: string;
  readonly deny_behavior?: "hide" | "disable" | "mask";
  readonly denied_background_requests?: number;
  readonly fallback_display: string;
  readonly validation_rule?: ValidationRule;
  readonly versioned?: boolean;
  readonly optimistic_lock_key?: string;
};

export type DataDictionarySpec = {
  readonly fields: readonly DictionaryField[];
};

export type PrimaryCta = {
  readonly label: string;
  readonly trigger_id: string;
  readonly required_cap?: string;
};

export type StateView = {
  readonly visible_elements: readonly string[];
  readonly primary_cta?: PrimaryCta;
  readonly has_manual_retry: boolean;
  readonly aria_live_mode: "off" | "polite" | "assertive";
};

export type ZoneStates = {
  readonly zone_id: string;
  readonly states: { readonly [S in DiscreteState]: StateView };
};

export type DiscreteStateSpec = {
  readonly zones: readonly ZoneStates[];
};

export type TransitionCondition = {
  readonly key: string;
  readonly equals: boolean;
};

/** Guard, event, and action tokens are open strings checked against active rule vocabularies. */
export type TransitionAction = {
  readonly kind: string;
  readonly target: string;
};

export type Transition = {
  readonly transition_id: string;
  readonly trigger_id: string;
  readonly event: string;
  readonly condition: TransitionCondition | null;
  readonly guards: readonly string[];
  readonly actions: readonly TransitionAction[];
  readonly next_state: DiscreteState | "unchanged";
};

export type TransitionSpec = {
  readonly transitions: readonly Transition[];
};

export type UrlSearchParam = {
  readonly key: string;
  readonly kind: "cursor" | "filter" | "selection";
  readonly reset_on_context_change: boolean;
};

export type ColdStartInvariant = {
  readonly on_empty_context: "render_empty_in_place" | "redirect_default" | "not_applicable";
  readonly max_url_replaces: 0 | 1;
};

export type OutboundShortcut = {
  readonly trigger_id: string;
  readonly label: string;
  readonly target_route: string;
  readonly required_cap?: string;
};

export type CrossPageNavigationSpec = {
  readonly required_context: readonly string[];
  readonly url_search_params: readonly UrlSearchParam[];
  readonly cold_start_invariant: ColdStartInvariant;
  readonly outbound_shortcuts?: readonly OutboundShortcut[];
};

export type LivingSpec = {
  readonly schema_version: "1";
  readonly spatial: SpatialTopologySpec;
  readonly dictionary: DataDictionarySpec;
  readonly discrete_states: DiscreteStateSpec;
  readonly transitions: TransitionSpec;
  readonly navigation: CrossPageNavigationSpec;
};
