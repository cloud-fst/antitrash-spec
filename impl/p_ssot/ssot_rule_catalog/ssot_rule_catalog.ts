/** Rule catalogs split into universal core axioms and pluggable domain packs. */

export type Axiom = "spatial" | "dictionary" | "discrete_states" | "transitions" | "navigation";

export type RuleDescriptor = {
  readonly rule_id: string;
  readonly axiom: Axiom;
  readonly summary: string;
};

export const CORE_RULES = [
  { rule_id: "CORE_SHELL_NO_REDECLARE", axiom: "spatial", summary: "A page inheriting the base shell must not redeclare a sidebar or topbar." },
  { rule_id: "CORE_EDIT_REQUIRES_OVERLAY", axiom: "spatial", summary: "Create or edit actions require an overlay_drawer or overlay_modal zone." },
  { rule_id: "CORE_WRITE_REQUIRES_VALIDATION", axiom: "dictionary", summary: "Writable fields require validation_rule, and versioned ones require optimistic_lock_key." },
  { rule_id: "CORE_EMPTY_REQUIRES_CTA", axiom: "discrete_states", summary: "The empty state requires a primary_cta." },
  { rule_id: "CORE_UNAVAILABLE_REQUIRES_RETRY_ASSERTIVE", axiom: "discrete_states", summary: "error_unavailable requires has_manual_retry true and assertive aria_live_mode." },
  { rule_id: "CORE_DENIED_FORBIDS_RETRY", axiom: "discrete_states", summary: "error_denied requires has_manual_retry false." },
  { rule_id: "CORE_DIRTY_DRAFT_ESCAPE_PAIR", axiom: "transitions", summary: "escape_key requires exclusive hasDirtyDraft branches, with confirm_dialog and unchanged when true." },
  { rule_id: "CORE_DIRTY_DRAFT_CLOSE_PAIR", axiom: "transitions", summary: "close_drawer requires exclusive hasDirtyDraft branches, with confirm_dialog and unchanged when true." },
  { rule_id: "CORE_DELETE_REQUIRES_CONFIRM", axiom: "transitions", summary: "Delete and revoke actions require confirm_dialog." },
  { rule_id: "CORE_409_SPLITS_REVISION_CONFLICT", axiom: "transitions", summary: "Conflict handling must split REVISION_CONFLICT from other business conflicts." },
  { rule_id: "CORE_FILTER_RESETS_ON_CONTEXT_CHANGE", axiom: "navigation", summary: "Cursor and filter params require reset_on_context_change true." },
  { rule_id: "CORE_CREATE_DECLARES_OUTBOUND_SHORTCUT", axiom: "navigation", summary: "A create action requires a matching outbound shortcut." },
] as const satisfies readonly RuleDescriptor[];

export type CoreRuleId = (typeof CORE_RULES)[number]["rule_id"];

export const DOMAIN_PACK_RULES = {
  iam_authz: [
    { rule_id: "IAM_NONPUBLIC_REQUIRES_DENY_BEHAVIOR", axiom: "dictionary", summary: "Non-PUBLIC fields require deny_behavior." },
    { rule_id: "IAM_DENY_LOCKS_BACKGROUND_REQUESTS", axiom: "dictionary", summary: "Non-PUBLIC fields require denied_background_requests 0." },
    { rule_id: "IAM_EMPTY_CTA_REQUIRES_CAP", axiom: "discrete_states", summary: "The empty-state primary_cta requires required_cap." },
    { rule_id: "IAM_DIRTY_DRAFT_SWITCH_STORE_PAIR", axiom: "transitions", summary: "switch_store requires exclusive hasDirtyDraft branches, with confirm_dialog and unchanged when true." },
    { rule_id: "IAM_SCHEMA_CHANGE_REQUIRES_IMPACT_PREVIEW", axiom: "transitions", summary: "Core schema changes require impact_preview." },
    { rule_id: "IAM_DENY_REQUIRES_SELF_LOCKOUT_SIMULATE", axiom: "transitions", summary: "Deny policy changes require self_lockout_simulate." },
    { rule_id: "IAM_STORE_EMPTY_RENDERS_IN_PLACE", axiom: "navigation", summary: "store_id context requires render_empty_in_place and max_url_replaces 0." },
  ],
} as const satisfies { readonly [pack: string]: readonly RuleDescriptor[] };

export type DomainPackId = keyof typeof DOMAIN_PACK_RULES;
export type IamRuleId = (typeof DOMAIN_PACK_RULES)["iam_authz"][number]["rule_id"];

export const DEFAULT_DOMAIN_PACKS = ["iam_authz"] as const;

export type Violation = {
  readonly rule_id: string;
  readonly json_path: string;
  readonly message: string;
};

export type ValidationResult =
  | { readonly status: "PASS"; readonly violations: readonly [] }
  | { readonly status: "FAIL"; readonly violations: readonly Violation[] };
