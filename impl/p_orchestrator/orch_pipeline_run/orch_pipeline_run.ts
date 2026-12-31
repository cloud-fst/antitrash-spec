/** Bounded five-stage loop. Role policy and thresholds come from the skill pack. */

import { z } from "zod";
import type { JsonValue, LivingSpec } from "../../p_ssot/ssot_axiom_schema/ssot_axiom_schema";
import type { LoopRole } from "../../p_ssot/ssot_invoke_contract/ssot_invoke_contract";
import type { FlowGap, ProposeResult, RoundAudit } from "../../p_ssot/ssot_mcp_contract/ssot_mcp_contract";
import type { Violation } from "../../p_ssot/ssot_rule_catalog/ssot_rule_catalog";
import {
  GAP_KINDS,
  HARD_MAX_SCENARIOS,
  type PageTraits,
} from "../../p_ssot/ssot_scenario_query/ssot_scenario_query";
import type { PromptContext, RunPipeline } from "../orch_pipeline_port/orch_pipeline_port";
import type { PipelineRunOptions } from "../orch_run_port/orch_run_port";
import type { SkillPack } from "../orch_skill_port/orch_skill_port";

type JsonObject = { readonly [key: string]: JsonValue };
type CallAudit = RoundAudit["calls"][number];

const json = (v: unknown): JsonValue => v as JsonValue;
const text = z.string().min(1);
const toSchema = (s: z.ZodType): JsonObject => z.toJSONSchema(s, { io: "input" }) as JsonObject;

const WRITE_RE = /\b(create|edit|update|save|submit|mutate|write|form|add)\b/i;
const DELETE_RE = /\b(delete|remove|revoke|destroy|purge)\b/i;
const DRAWER_RE = /\b(drawer|modal|side_panel|slideover|overlay)\b/i;
const FILTER_RE = /\b(filter|search|facet|query)\b/i;
const PAGINATION_RE = /\b(paginat|cursor|page_size|next_page|offset)\b/i;
const STORE_RE = /\b(store_id|switch_store|data_store|store_backed|store)\b/i;
const SCHEMA_EVOL_RE = /\b(schema_evol|schema_change|migrat|impact_preview|schema_version)\b/i;
const DENY_POLICY_RE = /\b(deny|rbac|permission|forbidden|403|policy|lockout|revok)\b/i;
const EXPLICIT_READ_ONLY_RE = /\b(read_only|readonly|read-only|audit|changelog|log_viewer|report_view)\b/i;

const HOTSPOT_KEYWORD_MAP: readonly { readonly re: RegExp; readonly tag: string }[] = [
  { re: /drawer|modal|overlay/i, tag: "drawer" },
  { re: /form|write|validation|dirty/i, tag: "form" },
  { re: /table|row|column/i, tag: "table" },
  { re: /filter|search|facet/i, tag: "filter" },
  { re: /cursor|paginat|offset/i, tag: "pagination" },
  { re: /delete|remove|revoke/i, tag: "delete" },
  { re: /store|version|optimistic|409|conflict/i, tag: "store" },
  { re: /deny|authz|iam|403|cap|lockout|permission/i, tag: "authz" },
  { re: /empty|cold_start/i, tag: "empty" },
  { re: /unavailable|timeout|504|retry|error/i, tag: "error" },
  { re: /toolbar|bulk/i, tag: "toolbar" },
  { re: /header|topbar|shell/i, tag: "header" },
  { re: /schema|migrat|impact_preview|422/i, tag: "A5" },
];

function collectStrings(value: JsonValue, out: string[]): void {
  if (typeof value === "string") {
    out.push(value);
    return;
  }
  if (Array.isArray(value)) {
    for (const item of value) {
      collectStrings(item, out);
    }
    return;
  }
  if (value !== null && typeof value === "object") {
    for (const val of Object.values(value)) {
      collectStrings(val, out);
    }
  }
}

export function extractPageTraits(
  baseSpec: LivingSpec | null,
  draft: JsonValue
): PageTraits {
  const draftTokens: string[] = [];
  collectStrings(draft, draftTokens);
  const draftText = draftTokens.join(" ");

  if (baseSpec !== null) {
    const has_write =
      baseSpec.dictionary.fields.some((f) => f.access_mode === "write") ||
      baseSpec.spatial.zones.some((z) => z.component === "form_panel") ||
      baseSpec.transitions.transitions.some(
        (t) =>
          WRITE_RE.test(t.event) ||
          t.actions.some((a) => WRITE_RE.test(a.kind))
      ) ||
      WRITE_RE.test(draftText);

    const has_delete =
      baseSpec.transitions.transitions.some(
        (t) =>
          DELETE_RE.test(t.event) ||
          DELETE_RE.test(t.trigger_id) ||
          t.actions.some((a) => DELETE_RE.test(a.kind))
      ) ||
      baseSpec.spatial.zones.some((z) =>
        z.elements.some(
          (e) => DELETE_RE.test(e.label) || DELETE_RE.test(e.element_id)
        )
      ) ||
      DELETE_RE.test(draftText);

    const has_drawer =
      baseSpec.spatial.zones.some(
        (z) => z.component === "overlay_drawer" || z.component === "overlay_modal"
      ) || DRAWER_RE.test(draftText);

    const has_filter =
      baseSpec.spatial.zones.some((z) => z.component === "filter_bar") ||
      baseSpec.navigation.url_search_params.some((p) => p.kind === "filter") ||
      FILTER_RE.test(draftText);

    const has_pagination =
      baseSpec.navigation.url_search_params.some((p) => p.kind === "cursor") ||
      PAGINATION_RE.test(draftText);

    const depends_on_store =
      baseSpec.navigation.required_context.some((c) => STORE_RE.test(c)) ||
      baseSpec.transitions.transitions.some((t) => STORE_RE.test(t.event)) ||
      baseSpec.dictionary.fields.some(
        (f) => f.versioned === true || f.optimistic_lock_key !== undefined
      ) ||
      STORE_RE.test(draftText);

    const has_schema_evolution =
      baseSpec.transitions.transitions.some(
        (t) =>
          SCHEMA_EVOL_RE.test(t.event) ||
          t.actions.some((a) => SCHEMA_EVOL_RE.test(a.kind))
      ) || SCHEMA_EVOL_RE.test(draftText);

    const has_deny_policy =
      baseSpec.dictionary.fields.some(
        (f) =>
          f.deny_behavior !== undefined ||
          (f.cap_code.length > 0 && f.cap_code !== "PUBLIC")
      ) ||
      baseSpec.transitions.transitions.some(
        (t) =>
          DENY_POLICY_RE.test(t.event) ||
          t.actions.some((a) => DENY_POLICY_RE.test(a.kind))
      ) ||
      DENY_POLICY_RE.test(draftText);

    const is_read_only = !(
      has_write ||
      has_delete ||
      has_schema_evolution ||
      has_deny_policy
    );

    return {
      is_read_only,
      has_write,
      has_delete,
      has_drawer,
      has_filter,
      has_pagination,
      depends_on_store,
      has_schema_evolution,
      has_deny_policy,
    };
  }

  const has_write = WRITE_RE.test(draftText);
  const has_delete = DELETE_RE.test(draftText);
  const has_drawer = DRAWER_RE.test(draftText);
  const has_filter = FILTER_RE.test(draftText);
  const has_pagination = PAGINATION_RE.test(draftText);
  const depends_on_store = STORE_RE.test(draftText);
  const has_schema_evolution = SCHEMA_EVOL_RE.test(draftText);
  const has_deny_policy = DENY_POLICY_RE.test(draftText);

  // Safeguard 2: zero-signal brand-new draft MUST NOT falsely trigger is_read_only.
  const hasWriteSide =
    has_write || has_delete || has_schema_evolution || has_deny_policy;
  const is_read_only = !hasWriteSide && EXPLICIT_READ_ONLY_RE.test(draftText);

  return {
    is_read_only,
    has_write,
    has_delete,
    has_drawer,
    has_filter,
    has_pagination,
    depends_on_store,
    has_schema_evolution,
    has_deny_policy,
  };
}

export function extractHotspotZones(
  violations: readonly Violation[],
  gaps: readonly FlowGap[]
): readonly string[] {
  const tokens = new Set<string>();

  const scanText = (raw: string): void => {
    for (const rule of HOTSPOT_KEYWORD_MAP) {
      if (rule.re.test(raw)) {
        tokens.add(rule.tag);
      }
    }
  };

  for (const v of violations) {
    tokens.add(v.rule_id.toLowerCase());
    const segments = v.json_path
      .replace(/^\$\.?/, "")
      .split(/[.[\]]+/)
      .filter((seg) => seg.length > 0 && !/^\d+$/.test(seg));
    for (const seg of segments) {
      tokens.add(seg.toLowerCase());
    }
    scanText(`${v.rule_id} ${v.json_path} ${v.message}`);
  }

  for (const g of gaps) {
    tokens.add(g.rubric_id.toLowerCase());
    tokens.add(g.kind.toLowerCase());
    scanText(`${g.rubric_id} ${g.description}`);
  }

  return [...tokens].sort();
}

const draftSchema = z.strictObject({
  summary: text,
  pages: z.array(z.strictObject({ page_id: text, purpose: text })).min(1),
  zones: z.array(z.strictObject({ zone_id: text, purpose: text, actions: z.array(text) })).min(1),
  data_tables: z.array(z.strictObject({ name: text, fields: z.array(text).min(1) })),
});

function gapSchema(pack: SkillPack) {
  const ids = pack.rubric.map((r) => r.rubric_id) as [string, ...string[]];
  const gap = z.strictObject({ gap_id: text, kind: z.enum(GAP_KINDS), rubric_id: z.enum(ids), blocking: z.boolean(), description: text });
  return z.strictObject({ gaps: z.array(gap).min(pack.convergence.min_gaps).max(pack.convergence.max_gaps) });
}

const e2eSchema = (pack: SkillPack) =>
  z.array(z.strictObject({ scenario_id: text, title: text, steps: z.array(text).min(1), expected: text })).min(pack.convergence.min_e2e_scenarios);

/** Nests the spec schema under `spec`, hoisting root-level definitions so refs stay valid. */
function compiledSchema(specSchema: JsonValue, pack: SkillPack): JsonObject {
  const { $schema, $defs, ...spec } = specSchema as JsonObject;
  return {
    ...($schema === undefined ? {} : { $schema }),
    ...($defs === undefined ? {} : { $defs }),
    type: "object",
    additionalProperties: false,
    required: ["spec", "e2e_scenarios"],
    properties: { spec, e2e_scenarios: toSchema(e2eSchema(pack)) },
  };
}

class StageAbort extends Error {
  constructor(
    readonly code: string,
    message: string,
  ) {
    super(message);
  }
}

export const runPipeline: RunPipeline = async ({ request, paths }, deps, options?: PipelineRunOptions): Promise<ProposeResult> => {
  const resume = options?.resume;
  const audit: RoundAudit[] = resume ? [...resume.initial_audit] : [];
  let last: JsonValue | null = null;
  const stop = (status: "EXHAUSTED" | "ABORTED", code: string, message: string): ProposeResult => ({ ok: false, status, code, message, last_candidate: last, audit });

  try {
    const pack = deps.loadLoopSkillPack();
    const policy = pack.convergence;
    const maxRounds = request.max_rounds ?? policy.default_max_rounds;
    if (!Number.isInteger(maxRounds) || maxRounds < policy.min_rounds || maxRounds > policy.max_rounds_limit) {
      return stop("ABORTED", "INVALID_MAX_ROUNDS", `max_rounds must be an integer in [${policy.min_rounds}, ${policy.max_rounds_limit}].`);
    }
    const { page_id } = request;
    const page = deps.readPage({ store_dir: paths.store_dir, page_id });
    if (!page.ok && page.code !== "PAGE_NOT_FOUND") return stop("ABORTED", page.code, page.message);
    const baseSpecObj: LivingSpec | null = page.ok ? page.stored.spec : null;
    const base_spec = page.ok ? json(page.stored.spec) : null;
    const base_version = page.ok ? page.stored.version : 0;

    const catalog = deps.describeAxioms();
    const effectiveDomainPacks = request.domain_packs && request.domain_packs.length > 0 ? request.domain_packs : pack.domain_packs;
    const unknown = effectiveDomainPacks.filter((id) => !catalog.domain_packs.some((p) => p.pack_id === id));
    if (unknown.length > 0) return stop("ABORTED", "UNKNOWN_DOMAIN_PACK", `Skill pack names unknown domain packs: ${unknown.join(", ")}.`);
    const rules = json([...catalog.core_rules, ...catalog.domain_packs.filter((p) => effectiveDomainPacks.includes(p.pack_id)).flatMap((p) => p.rules)]);
    const blockingRubric = new Set(pack.rubric.filter((r) => r.blocking).map((r) => r.rubric_id));
    const gaps = gapSchema(pack);
    const e2e = e2eSchema(pack);
    const schemas = { generator: toSchema(draftSchema), critic: toSchema(gaps), compiler: compiledSchema(catalog.json_schema, pack) };

    const maxTokensBudget = options?.max_tokens_budget ?? request.max_tokens_budget;
    let tokens_used = resume?.initial_tokens_used ?? 0;
    let feedback: JsonValue = resume?.initial_feedback ?? null;
    let prevViolations: readonly Violation[] = resume?.initial_violations ?? [];
    let prevGaps: readonly FlowGap[] = resume?.initial_gaps ?? [];
    const startRound = Math.max(1, resume?.start_round ?? 1);

    for (let round = startRound; round <= maxRounds; round++) {
      const calls: CallAudit[] = [];
      const stage = async (role: LoopRole, context: PromptContext): Promise<JsonValue> => {
        if (maxTokensBudget !== undefined && tokens_used >= maxTokensBudget) {
          throw new StageAbort("ERR_BUDGET_EXHAUSTED", `Token budget exhausted (${tokens_used}/${maxTokensBudget}) before ${role}.`);
        }
        const prompt = deps.assemblePrompt(pack, role, context);
        const res = await deps.invoke({ ...prompt, json_schema: schemas[role], budget: { round, tokens_used }, trace_path: paths.trace_path });
        tokens_used += res.usage.tokens_in + res.usage.tokens_out;
        if (!res.ok) {
          audit.push({ round, calls, gaps: [], violations: [], converged: false });
          throw new StageAbort(res.code, `${role}: ${res.message}`);
        }
        calls.push({ role, model_id: res.model_id, usage: res.usage, latency_ms: res.latency_ms });
        return res.data;
      };

      // Stage 1: expand the skeleton.
      const draft = await stage("generator", { page_id, round, user_story: request.user_story, base_spec, reference_artifacts: json(request.reference_artifacts), feedback });

      // Per-round deterministic trait pruning, rotation, and hotspot feedback.
      const page_traits = extractPageTraits(baseSpecObj, draft);
      const hotspot_zones = extractHotspotZones(prevViolations, prevGaps);
      const seenScenarioIds = new Set<string>();
      const roundScenarios = pack.scenario_queries
        .flatMap((q) =>
          deps.resolveScenarios({
            ...q,
            page_traits,
            round_index: round,
            hotspot_zones,
          })
        )
        .filter((s) => {
          if (seenScenarioIds.has(s.id)) return false;
          seenScenarioIds.add(s.id);
          return true;
        })
        .slice(0, HARD_MAX_SCENARIOS);
      const scenarios = json(roundScenarios);

      // Stage 2: isolated critique.
      const review = gaps.parse(await stage("critic", { round, draft, scenarios, rubric: json(pack.rubric) }));
      const found: FlowGap[] = review.gaps.map((g) => ({ ...g, blocking: g.blocking && blockingRubric.has(g.rubric_id) }));
      // Stage 3: isolated compilation.
      const compiled = (await stage("compiler", { page_id, round, base_spec, draft, gaps: json(found), feedback, rules, spec_schema: catalog.json_schema })) as JsonObject;
      const spec = compiled.spec ?? null;
      const e2e_scenarios = e2e.parse(compiled.e2e_scenarios);
      last = spec;

      // Stage 4: deterministic judgement.
      const verdict = deps.judge({ spec, domain_packs: effectiveDomainPacks });
      const violations: Violation[] = [...verdict.violations];
      const specPage = ((spec as JsonObject | null)?.spatial as JsonObject | undefined)?.page_id;
      if (verdict.status === "PASS" && specPage !== page_id) {
        violations.push({ rule_id: "PAGE_MISMATCH", json_path: "$.spatial.page_id", message: `Expected page_id ${page_id}.` });
      }
      const blocking = found.filter((g) => g.blocking);
      const converged = round >= policy.min_rounds && violations.length <= policy.max_violations && blocking.length <= policy.max_blocking_gaps;
      const roundAudit: RoundAudit = { round, calls, gaps: found, violations, converged };
      audit.push(roundAudit);

      const nextFeedback = json({ violations, blocking_gaps: blocking, previous_spec: spec });
      options?.onRoundComplete?.({
        round,
        spec,
        audit: roundAudit,
        violations,
        gaps: found,
        feedback: nextFeedback,
        tokens_used,
      });

      if (converged) {
        // Stage 5: store the candidate for human review.
        const saved = deps.saveCandidate({ store_dir: paths.store_dir, page_id, base_version, spec, domain_packs: effectiveDomainPacks, e2e_scenarios, audit: [...audit] });
        if (!saved.ok) return stop("ABORTED", saved.code, saved.message);
        return { ok: true, status: "CONVERGED", candidate: saved.candidate };
      }
      prevViolations = violations;
      prevGaps = found;
      feedback = nextFeedback;
    }
    return stop("EXHAUSTED", "MAX_ROUNDS_EXHAUSTED", `No convergence within ${maxRounds} rounds.`);
  } catch (err) {
    if (err instanceof StageAbort) return stop("ABORTED", err.code, err.message);
    if (err instanceof Error) return stop("ABORTED", err.name, err.message);
    throw err;
  }
};
