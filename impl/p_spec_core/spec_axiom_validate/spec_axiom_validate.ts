/** Deterministic judge: Zod gate, core axioms, then requested domain packs. */

import { z } from "zod";
import {
  ELEMENT_KINDS,
  ZONE_COMPONENTS,
  type JsonValue,
  type LivingSpec,
  type Transition,
} from "../../p_ssot/ssot_axiom_schema/ssot_axiom_schema";
import type { AxiomCatalog } from "../../p_ssot/ssot_mcp_contract/ssot_mcp_contract";
import {
  CORE_RULES,
  DEFAULT_DOMAIN_PACKS,
  type CoreRuleId,
  type ValidationResult,
  type Violation,
} from "../../p_ssot/ssot_rule_catalog/ssot_rule_catalog";
import type { DomainPack, DomainPackRegistry, RuleEvaluator, RuleVocabulary } from "../spec_pack_port/spec_pack_port";
import type { ParseResult } from "../spec_schema_bind/spec_schema_bind";

const id = z.string().regex(/^[A-Za-z0-9][A-Za-z0-9_.-]{0,63}$/);
const pageId = z.string().regex(/^[a-z0-9][a-z0-9_-]{0,63}$/);
const text = z.string().min(1);
const route = z.string().regex(/^\/[A-Za-z0-9_\-/:.{}\[\]]*$/);
const state = z.enum(["loading", "empty", "ready", "error_denied", "error_unavailable"]);

const element = z.strictObject({
  element_id: id,
  kind: z.enum(ELEMENT_KINDS),
  label: text,
  field_key: id.optional(),
  trigger_id: id.optional(),
});

const spatial = z.strictObject({
  page_id: pageId,
  title: text,
  route_pattern: route,
  inherits_base_shell: z.boolean(),
  zones: z
    .array(z.strictObject({ zone_id: id, component: z.enum(ZONE_COMPONENTS), label: text, elements: z.array(element) }))
    .min(1),
});

const field = z.strictObject({
  field_key: id,
  zone_id: id,
  access_mode: z.enum(["read", "write"]),
  cap_code: text,
  deny_behavior: z.enum(["hide", "disable", "mask"]).optional(),
  denied_background_requests: z.number().int().min(0).optional(),
  fallback_display: text,
  validation_rule: z
    .strictObject({ kind: z.enum(["required", "pattern", "length", "range", "enum"]), constraint: text })
    .optional(),
  versioned: z.boolean().optional(),
  optimistic_lock_key: id.optional(),
});

const view = z.strictObject({
  visible_elements: z.array(id),
  primary_cta: z.strictObject({ label: text, trigger_id: id, required_cap: text.optional() }).optional(),
  has_manual_retry: z.boolean(),
  aria_live_mode: z.enum(["off", "polite", "assertive"]),
});

const zoneStates = z.strictObject({
  zone_id: id,
  states: z.strictObject({ loading: view, empty: view, ready: view, error_denied: view, error_unavailable: view }),
});

const transition = z.strictObject({
  transition_id: id,
  trigger_id: id,
  event: id,
  condition: z.strictObject({ key: id, equals: z.boolean() }).nullable(),
  guards: z.array(id),
  actions: z.array(z.strictObject({ kind: id, target: text })),
  next_state: z.union([state, z.literal("unchanged")]),
});

const navigation = z.strictObject({
  required_context: z.array(id),
  url_search_params: z.array(
    z.strictObject({ key: id, kind: z.enum(["cursor", "filter", "selection"]), reset_on_context_change: z.boolean() }),
  ),
  cold_start_invariant: z.strictObject({
    on_empty_context: z.enum(["render_empty_in_place", "redirect_default", "not_applicable"]),
    max_url_replaces: z.union([z.literal(0), z.literal(1)]),
  }),
  outbound_shortcuts: z
    .array(z.strictObject({ trigger_id: id, label: text, target_route: route, required_cap: text.optional() }))
    .optional(),
});

const livingSpec = z.strictObject({
  schema_version: z.literal("1"),
  spatial,
  dictionary: z.strictObject({ fields: z.array(field) }),
  discrete_states: z.strictObject({ zones: z.array(zoneStates) }),
  transitions: z.strictObject({ transitions: z.array(transition) }),
  navigation,
});

const CORE_VOCABULARY: RuleVocabulary = {
  events: ["click", "submit", "change", "escape_key", "close_drawer", "http_409"],
  guards: ["confirm_dialog", "singleflight_cooldown"],
  actions: [
    "open_overlay",
    "close_overlay",
    "create",
    "edit",
    "delete",
    "revoke",
    "reload",
    "navigate",
    "filter",
    "paginate",
    "resolve_conflict",
    "show_notice",
  ],
};

const v = (rule_id: string, json_path: string, message: string): Violation => ({ rule_id, json_path, message });
const schemaError = (path: string, message: string): Violation => v("SCHEMA_INVALID", path, message);

function toPath(parts: readonly PropertyKey[]): string {
  return parts.reduce<string>((acc, p) => (typeof p === "number" ? `${acc}[${p}]` : `${acc}.${String(p)}`), "$");
}

function duplicates(ids: readonly string[], path: (i: number) => string): Violation[] {
  const seen = new Set<string>();
  return ids.flatMap((x, i) => {
    if (seen.has(x)) return [schemaError(path(i), `Duplicate identifier ${x}.`)];
    seen.add(x);
    return [];
  });
}

function referenceErrors(spec: LivingSpec): Violation[] {
  const zones = new Map(spec.spatial.zones.map((zone) => [zone.zone_id, zone]));
  const fields = new Set(spec.dictionary.fields.map((f) => f.field_key));
  const covered = new Set(spec.discrete_states.zones.map((zs) => zs.zone_id));
  const out: Violation[] = [
    ...duplicates(spec.spatial.zones.map((zone) => zone.zone_id), (i) => `$.spatial.zones[${i}].zone_id`),
    ...duplicates(spec.dictionary.fields.map((f) => f.field_key), (i) => `$.dictionary.fields[${i}].field_key`),
    ...duplicates(spec.discrete_states.zones.map((zs) => zs.zone_id), (i) => `$.discrete_states.zones[${i}].zone_id`),
    ...duplicates(
      spec.transitions.transitions.map((t) => t.transition_id),
      (i) => `$.transitions.transitions[${i}].transition_id`,
    ),
  ];
  spec.spatial.zones.forEach((zone, i) => {
    if (!covered.has(zone.zone_id)) out.push(schemaError("$.discrete_states.zones", `Zone ${zone.zone_id} has no five-state entry.`));
    out.push(...duplicates(zone.elements.map((e) => e.element_id), (j) => `$.spatial.zones[${i}].elements[${j}].element_id`));
    zone.elements.forEach((e, j) => {
      if (e.field_key !== undefined && !fields.has(e.field_key)) {
        out.push(schemaError(`$.spatial.zones[${i}].elements[${j}].field_key`, `Unknown field ${e.field_key}.`));
      }
    });
  });
  spec.dictionary.fields.forEach((f, i) => {
    if (!zones.has(f.zone_id)) out.push(schemaError(`$.dictionary.fields[${i}].zone_id`, `Unknown zone ${f.zone_id}.`));
  });
  spec.discrete_states.zones.forEach((zs, i) => {
    const zone = zones.get(zs.zone_id);
    if (!zone) {
      out.push(schemaError(`$.discrete_states.zones[${i}].zone_id`, `Unknown zone ${zs.zone_id}.`));
      return;
    }
    const known = new Set(zone.elements.map((e) => e.element_id));
    for (const [name, sv] of Object.entries(zs.states)) {
      sv.visible_elements.forEach((e, j) => {
        if (!known.has(e)) {
          out.push(schemaError(`$.discrete_states.zones[${i}].states.${name}.visible_elements[${j}]`, `Unknown element ${e}.`));
        }
      });
    }
  });
  return out;
}

function vocabularyErrors(spec: LivingSpec, packs: readonly DomainPack[]): Violation[] {
  const all = [CORE_VOCABULARY, ...packs.map((p) => p.vocabulary)];
  const events = new Set(all.flatMap((x) => x.events));
  const guards = new Set(all.flatMap((x) => x.guards));
  const actions = new Set(all.flatMap((x) => x.actions));
  return spec.transitions.transitions.flatMap((t, i) => {
    const at = `$.transitions.transitions[${i}]`;
    return [
      ...(events.has(t.event) ? [] : [schemaError(`${at}.event`, `Unknown event ${t.event} for the active rule packs.`)]),
      ...t.guards.flatMap((g, j) => (guards.has(g) ? [] : [schemaError(`${at}.guards[${j}]`, `Unknown guard ${g} for the active rule packs.`)])),
      ...t.actions.flatMap((a, j) =>
        actions.has(a.kind) ? [] : [schemaError(`${at}.actions[${j}].kind`, `Unknown action ${a.kind} for the active rule packs.`)],
      ),
    ];
  });
}

const tPath = (i: number): string => `$.transitions.transitions[${i}]`;
const hasAction = (t: Transition, kinds: readonly string[]): boolean => t.actions.some((a) => kinds.includes(a.kind));

function eachTransition(spec: LivingSpec, test: (t: Transition) => boolean, make: (t: Transition, i: number) => Violation): Violation[] {
  return spec.transitions.transitions.flatMap((t, i) => (test(t) ? [make(t, i)] : []));
}

function dirtyPair(spec: LivingSpec, event: string, rule: string): Violation[] {
  const groups = new Map<string, { t: Transition; i: number }[]>();
  spec.transitions.transitions.forEach((t, i) => {
    if (t.event === event) groups.set(t.trigger_id, [...(groups.get(t.trigger_id) ?? []), { t, i }]);
  });
  return [...groups.entries()].flatMap(([trigger, rows]) => {
    const at = tPath(rows[0]!.i);
    const branch = (flag: boolean) => rows.filter((r) => r.t.condition?.key === "hasDirtyDraft" && r.t.condition.equals === flag);
    const dirty = branch(true);
    const clean = branch(false);
    if (rows.length !== 2 || dirty.length !== 1 || clean.length !== 1) {
      return [v(rule, at, `${event} on ${trigger} needs exactly one hasDirtyDraft true and one false branch.`)];
    }
    const d = dirty[0]!;
    return d.t.guards.includes("confirm_dialog") && d.t.next_state === "unchanged"
      ? []
      : [v(rule, tPath(d.i), `${event} with hasDirtyDraft true needs confirm_dialog and next_state unchanged.`)];
  });
}

const CORE_EVALUATORS: { readonly [K in CoreRuleId]: RuleEvaluator } = {
  CORE_SHELL_NO_REDECLARE: (s) =>
    s.spatial.inherits_base_shell
      ? s.spatial.zones.flatMap((zone, i) =>
          zone.component === "sidebar" || zone.component === "topbar"
            ? [v("CORE_SHELL_NO_REDECLARE", `$.spatial.zones[${i}].component`, `Zone ${zone.zone_id} redeclares the inherited ${zone.component}.`)]
            : [],
        )
      : [],
  CORE_EDIT_REQUIRES_OVERLAY: (s) =>
    s.spatial.zones.some((zone) => zone.component === "overlay_drawer" || zone.component === "overlay_modal")
      ? []
      : eachTransition(s, (t) => hasAction(t, ["create", "edit"]), (t, i) =>
          v("CORE_EDIT_REQUIRES_OVERLAY", `${tPath(i)}.actions`, `${t.transition_id} edits data but no overlay zone exists.`),
        ),
  CORE_WRITE_REQUIRES_VALIDATION: (s) =>
    s.dictionary.fields.flatMap((f, i) => {
      if (f.access_mode !== "write") return [];
      const at = `$.dictionary.fields[${i}]`;
      return [
        ...(f.validation_rule ? [] : [v("CORE_WRITE_REQUIRES_VALIDATION", `${at}.validation_rule`, `${f.field_key} needs validation_rule.`)]),
        ...(f.versioned && !f.optimistic_lock_key
          ? [v("CORE_WRITE_REQUIRES_VALIDATION", `${at}.optimistic_lock_key`, `${f.field_key} is versioned and needs optimistic_lock_key.`)]
          : []),
      ];
    }),
  CORE_EMPTY_REQUIRES_CTA: (s) =>
    s.discrete_states.zones.flatMap((zs, i) =>
      zs.states.empty.primary_cta
        ? []
        : [v("CORE_EMPTY_REQUIRES_CTA", `$.discrete_states.zones[${i}].states.empty.primary_cta`, `${zs.zone_id} needs an empty-state CTA.`)],
    ),
  CORE_UNAVAILABLE_REQUIRES_RETRY_ASSERTIVE: (s) =>
    s.discrete_states.zones.flatMap((zs, i) => {
      const sv = zs.states.error_unavailable;
      const at = `$.discrete_states.zones[${i}].states.error_unavailable`;
      return [
        ...(sv.has_manual_retry ? [] : [v("CORE_UNAVAILABLE_REQUIRES_RETRY_ASSERTIVE", `${at}.has_manual_retry`, "Manual retry is required.")]),
        ...(sv.aria_live_mode === "assertive"
          ? []
          : [v("CORE_UNAVAILABLE_REQUIRES_RETRY_ASSERTIVE", `${at}.aria_live_mode`, "aria_live_mode must be assertive.")]),
      ];
    }),
  CORE_DENIED_FORBIDS_RETRY: (s) =>
    s.discrete_states.zones.flatMap((zs, i) =>
      zs.states.error_denied.has_manual_retry
        ? [v("CORE_DENIED_FORBIDS_RETRY", `$.discrete_states.zones[${i}].states.error_denied.has_manual_retry`, "Retry is forbidden when denied.")]
        : [],
    ),
  CORE_DIRTY_DRAFT_ESCAPE_PAIR: (s) => dirtyPair(s, "escape_key", "CORE_DIRTY_DRAFT_ESCAPE_PAIR"),
  CORE_DIRTY_DRAFT_CLOSE_PAIR: (s) => dirtyPair(s, "close_drawer", "CORE_DIRTY_DRAFT_CLOSE_PAIR"),
  CORE_DELETE_REQUIRES_CONFIRM: (s) =>
    eachTransition(s, (t) => hasAction(t, ["delete", "revoke"]) && !t.guards.includes("confirm_dialog"), (t, i) =>
      v("CORE_DELETE_REQUIRES_CONFIRM", `${tPath(i)}.guards`, `${t.transition_id} needs confirm_dialog.`),
    ),
  CORE_409_SPLITS_REVISION_CONFLICT: (s) => {
    const rule = "CORE_409_SPLITS_REVISION_CONFLICT";
    const rows = s.transitions.transitions.map((t, i) => ({ t, i })).filter((r) => r.t.event === "http_409");
    if (rows.length === 0) {
      return s.dictionary.fields.some((f) => f.versioned)
        ? [v(rule, "$.transitions.transitions", "Versioned fields require split http_409 handling.")]
        : [];
    }
    const triggers = [...new Set(rows.map((r) => r.t.trigger_id))];
    return triggers.flatMap((trigger) => {
      const group = rows.filter((r) => r.t.trigger_id === trigger);
      const has = (flag: boolean) => group.some((r) => r.t.condition?.key === "REVISION_CONFLICT" && r.t.condition.equals === flag);
      return has(true) && has(false)
        ? []
        : [v(rule, tPath(group[0]!.i), `http_409 on ${trigger} needs REVISION_CONFLICT true and false branches.`)];
    });
  },
  CORE_FILTER_RESETS_ON_CONTEXT_CHANGE: (s) =>
    s.navigation.url_search_params.flatMap((p, i) =>
      p.kind !== "selection" && !p.reset_on_context_change
        ? [v("CORE_FILTER_RESETS_ON_CONTEXT_CHANGE", `$.navigation.url_search_params[${i}].reset_on_context_change`, `${p.key} must reset on context change.`)]
        : [],
    ),
  CORE_CREATE_DECLARES_OUTBOUND_SHORTCUT: (s) => {
    const linked = new Set((s.navigation.outbound_shortcuts ?? []).map((o) => o.trigger_id));
    return eachTransition(s, (t) => hasAction(t, ["create"]) && !linked.has(t.trigger_id), (t, i) =>
      v("CORE_CREATE_DECLARES_OUTBOUND_SHORTCUT", tPath(i), `${t.trigger_id} creates an entity without an outbound shortcut.`),
    );
  },
};

const verdict = (violations: readonly Violation[]): ValidationResult =>
  violations.length === 0 ? { status: "PASS", violations: [] } : { status: "FAIL", violations };

function resolvePacks(domainPacks: readonly string[], registry: DomainPackRegistry): { packs: DomainPack[]; errors: Violation[] } {
  const packs: DomainPack[] = [];
  const errors: Violation[] = [];
  for (const name of new Set(domainPacks)) {
    const pack = Object.hasOwn(registry, name) ? registry[name] : undefined;
    if (pack) packs.push(pack);
    else errors.push(v("UNKNOWN_DOMAIN_PACK", "domainPacks", `Unknown domain pack ${name}.`));
  }
  return { packs, errors };
}

function parse(spec: JsonValue, packs: readonly DomainPack[]): ParseResult {
  const parsed = livingSpec.safeParse(spec);
  if (!parsed.success) {
    return { ok: false, result: verdict(parsed.error.issues.map((iss) => schemaError(toPath(iss.path), iss.message))) };
  }
  const value: LivingSpec = parsed.data;
  const errors = [...referenceErrors(value), ...vocabularyErrors(value, packs)];
  return errors.length === 0 ? { ok: true, spec: value } : { ok: false, result: verdict(errors) };
}

export function runJudge(spec: JsonValue, domainPacks: readonly string[], registry: DomainPackRegistry): ValidationResult {
  const { packs, errors } = resolvePacks(domainPacks, registry);
  if (errors.length > 0) return verdict(errors);
  const parsed = parse(spec, packs);
  if (!parsed.ok) return parsed.result;
  const core = CORE_RULES.flatMap((r) => CORE_EVALUATORS[r.rule_id](parsed.spec));
  const extra = packs.flatMap((p) =>
    p.rules.flatMap((r) => {
      const evaluate = p.evaluators[r.rule_id];
      if (!evaluate) throw new Error(`Pack ${p.pack_id} has no evaluator for ${r.rule_id}.`);
      return evaluate(parsed.spec);
    }),
  );
  return verdict([...core, ...extra]);
}

/** Structural parse for rendering and storage, accepting every registered vocabulary. */
export function parseSpec(spec: JsonValue, registry: DomainPackRegistry): ParseResult {
  return parse(spec, Object.values(registry));
}

export function describeAxioms(registry: DomainPackRegistry): AxiomCatalog {
  const packs = Object.values(registry);
  const schema = z.toJSONSchema(livingSpec, { io: "input" }) as Record<string, unknown>;
  const all = [CORE_VOCABULARY, ...packs.map((p) => p.vocabulary)];
  const vocabulary = {
    events: all.flatMap((x) => x.events),
    guards: all.flatMap((x) => x.guards),
    actions: all.flatMap((x) => x.actions),
  };
  return {
    json_schema: { ...schema, "x-vocabulary": vocabulary } as JsonValue,
    core_rules: CORE_RULES,
    domain_packs: packs.map((p) => ({ pack_id: p.pack_id, rules: p.rules })),
    default_domain_packs: DEFAULT_DOMAIN_PACKS,
  };
}
