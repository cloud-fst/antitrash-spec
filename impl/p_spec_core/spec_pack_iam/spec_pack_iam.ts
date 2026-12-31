/** iam_authz domain rule pack. */

import type { DictionaryField, LivingSpec, Transition } from "../../p_ssot/ssot_axiom_schema/ssot_axiom_schema";
import { DOMAIN_PACK_RULES, type IamRuleId, type Violation } from "../../p_ssot/ssot_rule_catalog/ssot_rule_catalog";
import type { DomainPack, RuleEvaluator } from "../spec_pack_port/spec_pack_port";

const v = (rule_id: IamRuleId, json_path: string, message: string): Violation => ({ rule_id, json_path, message });
const tPath = (i: number): string => `$.transitions.transitions[${i}]`;

function guardedFields(s: LivingSpec, bad: (f: DictionaryField) => boolean, make: (f: DictionaryField, at: string) => Violation): Violation[] {
  return s.dictionary.fields.flatMap((f, i) => (f.cap_code !== "PUBLIC" && bad(f) ? [make(f, `$.dictionary.fields[${i}]`)] : []));
}

function needsGuard(s: LivingSpec, action: string, guard: string, rule: IamRuleId): Violation[] {
  return s.transitions.transitions.flatMap((t, i) =>
    t.actions.some((a) => a.kind === action) && !t.guards.includes(guard)
      ? [v(rule, `${tPath(i)}.guards`, `${t.transition_id} performs ${action} without ${guard}.`)]
      : [],
  );
}

function switchStorePair(s: LivingSpec): Violation[] {
  const rule = "IAM_DIRTY_DRAFT_SWITCH_STORE_PAIR";
  const groups = new Map<string, { t: Transition; i: number }[]>();
  s.transitions.transitions.forEach((t, i) => {
    if (t.event === "switch_store") groups.set(t.trigger_id, [...(groups.get(t.trigger_id) ?? []), { t, i }]);
  });
  return [...groups.entries()].flatMap(([trigger, rows]) => {
    const branch = (flag: boolean) => rows.filter((r) => r.t.condition?.key === "hasDirtyDraft" && r.t.condition.equals === flag);
    const dirty = branch(true);
    if (rows.length !== 2 || dirty.length !== 1 || branch(false).length !== 1) {
      return [v(rule, tPath(rows[0]!.i), `switch_store on ${trigger} needs exactly one hasDirtyDraft true and one false branch.`)];
    }
    const d = dirty[0]!;
    return d.t.guards.includes("confirm_dialog") && d.t.next_state === "unchanged"
      ? []
      : [v(rule, tPath(d.i), "switch_store with hasDirtyDraft true needs confirm_dialog and next_state unchanged.")];
  });
}

const EVALUATORS: { readonly [K in IamRuleId]: RuleEvaluator } = {
  IAM_NONPUBLIC_REQUIRES_DENY_BEHAVIOR: (s) =>
    guardedFields(s, (f) => f.deny_behavior === undefined, (f, at) =>
      v("IAM_NONPUBLIC_REQUIRES_DENY_BEHAVIOR", `${at}.deny_behavior`, `${f.field_key} (${f.cap_code}) needs deny_behavior.`),
    ),
  IAM_DENY_LOCKS_BACKGROUND_REQUESTS: (s) =>
    guardedFields(s, (f) => f.denied_background_requests !== 0, (f, at) =>
      v("IAM_DENY_LOCKS_BACKGROUND_REQUESTS", `${at}.denied_background_requests`, `${f.field_key} must lock denied background requests to 0.`),
    ),
  IAM_EMPTY_CTA_REQUIRES_CAP: (s) =>
    s.discrete_states.zones.flatMap((zs, i) => {
      const cta = zs.states.empty.primary_cta;
      return cta && !cta.required_cap
        ? [v("IAM_EMPTY_CTA_REQUIRES_CAP", `$.discrete_states.zones[${i}].states.empty.primary_cta.required_cap`, `${zs.zone_id} CTA needs required_cap.`)]
        : [];
    }),
  IAM_DIRTY_DRAFT_SWITCH_STORE_PAIR: switchStorePair,
  IAM_SCHEMA_CHANGE_REQUIRES_IMPACT_PREVIEW: (s) =>
    needsGuard(s, "change_schema", "impact_preview", "IAM_SCHEMA_CHANGE_REQUIRES_IMPACT_PREVIEW"),
  IAM_DENY_REQUIRES_SELF_LOCKOUT_SIMULATE: (s) =>
    needsGuard(s, "apply_deny_policy", "self_lockout_simulate", "IAM_DENY_REQUIRES_SELF_LOCKOUT_SIMULATE"),
  IAM_STORE_EMPTY_RENDERS_IN_PLACE: (s) => {
    const c = s.navigation.cold_start_invariant;
    if (!s.navigation.required_context.includes("store_id")) return [];
    return c.on_empty_context === "render_empty_in_place" && c.max_url_replaces === 0
      ? []
      : [v("IAM_STORE_EMPTY_RENDERS_IN_PLACE", "$.navigation.cold_start_invariant", "store_id context needs render_empty_in_place and max_url_replaces 0.")];
  },
};

export const IAM_AUTHZ_PACK: DomainPack = {
  pack_id: "iam_authz",
  rules: DOMAIN_PACK_RULES.iam_authz,
  vocabulary: {
    events: ["switch_store"],
    guards: ["impact_preview", "self_lockout_simulate"],
    actions: ["change_schema", "apply_deny_policy"],
  },
  evaluators: EVALUATORS,
};
