/** Loads and checks the built-in LoopSkillPack. */

import { z } from "zod";
import { LOOP_ROLES } from "../../p_ssot/ssot_invoke_contract/ssot_invoke_contract";
import { PROMPT_SLOTS } from "../../p_ssot/ssot_loop_skill/ssot_loop_skill";
import {
  HARD_MAX_SCENARIOS,
  SCENARIO_QUERY_CATEGORIES,
} from "../../p_ssot/ssot_scenario_query/ssot_scenario_query";
import type { LoadLoopSkillPack, SkillPack } from "../orch_skill_port/orch_skill_port";
import builtin from "./loop_skill_pack.json";

export class SkillPackError extends Error {
  constructor(message: string) {
    super(message);
    this.name = "SkillPackError";
  }
}

const text = z.string().min(1);
const count = z.number().int().min(0);
const positive = z.number().int().min(1);
const slots = (t: string) => [...t.matchAll(/\{\{\s*([a-z_]+)\s*\}\}/g)].map((m) => m[1]!);

const role = z.strictObject({
  system_prompt: text,
  user_template: text.refine((t) => slots(t).every((s) => (PROMPT_SLOTS as readonly string[]).includes(s)), "unknown prompt slot"),
  temperature: z.number().min(0).max(2).nullable(),
});

const pageTraitsSchema = z.strictObject({
  is_read_only: z.boolean(),
  has_write: z.boolean(),
  has_delete: z.boolean(),
  has_drawer: z.boolean(),
  has_filter: z.boolean(),
  has_pagination: z.boolean(),
  depends_on_store: z.boolean(),
  has_schema_evolution: z.boolean(),
  has_deny_policy: z.boolean(),
});

const [generator, critic, compiler] = LOOP_ROLES;
const packSchema = z.strictObject({
  pack_id: text,
  roles: z.strictObject({
    [generator]: role.refine((r) => slots(r.user_template).includes("reference_artifacts"), "generator template must include reference_artifacts"),
    [critic]: role,
    [compiler]: role,
  }),
  rubric: z.array(z.strictObject({ rubric_id: text, criterion: text, blocking: z.boolean() })).min(1),
  convergence: z
    .strictObject({
      default_max_rounds: positive,
      max_rounds_limit: positive,
      min_rounds: positive,
      max_violations: z.literal(0),
      max_blocking_gaps: count,
      min_gaps: count,
      max_gaps: positive,
      min_e2e_scenarios: positive,
    })
    .refine((c) => c.min_rounds <= c.default_max_rounds && c.default_max_rounds <= c.max_rounds_limit, "inconsistent round bounds")
    .refine((c) => c.min_gaps <= c.max_gaps, "inconsistent gap bounds"),
  domain_packs: z.array(text),
  scenario_queries: z
    .array(
      z.strictObject({
        category: z.enum(SCENARIO_QUERY_CATEGORIES),
        dimensions: z
          .strictObject({
            actors: z.array(text).optional(),
            actions: z.array(text).optional(),
            chaos: z.array(text).optional(),
          })
          .optional(),
        limit: positive.optional(),
        page_traits: pageTraitsSchema.optional(),
        round_index: positive.optional(),
        hotspot_zones: z.array(text).optional(),
        max_scenarios: z.number().int().min(1).max(HARD_MAX_SCENARIOS).optional(),
      }),
    )
    .min(1),
});

export function parseLoopSkillPack(raw: unknown): SkillPack {
  const parsed = packSchema.safeParse(raw);
  if (parsed.success) return parsed.data;
  throw new SkillPackError(`Invalid skill pack: ${parsed.error.issues.map((i) => `${i.path.join(".")}: ${i.message}`).join("; ")}`);
}

export const loadLoopSkillPack: LoadLoopSkillPack = () => parseLoopSkillPack(builtin);
