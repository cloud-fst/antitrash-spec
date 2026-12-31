/** Inert shape of a data-driven adversarial loop skill pack. */

import type { LoopRole } from "../ssot_invoke_contract/ssot_invoke_contract";
import type { ScenarioQuery } from "../ssot_scenario_query/ssot_scenario_query";

export const PROMPT_SLOTS = [
  "page_id",
  "user_story",
  "round",
  "base_spec",
  "reference_artifacts",
  "draft",
  "scenarios",
  "rubric",
  "gaps",
  "feedback",
  "spec_schema",
  "rules",
] as const;
export type PromptSlot = (typeof PROMPT_SLOTS)[number];

/** Templates use {{slot}} placeholders drawn from PROMPT_SLOTS. */
export type RoleSkill = {
  readonly system_prompt: string;
  readonly user_template: string;
  readonly temperature: number | null;
};

export type RubricRow = {
  readonly rubric_id: string;
  readonly criterion: string;
  readonly blocking: boolean;
};

export type ConvergencePolicy = {
  readonly default_max_rounds: number;
  readonly max_rounds_limit: number;
  readonly min_rounds: number;
  readonly max_violations: number;
  readonly max_blocking_gaps: number;
  readonly min_gaps: number;
  readonly max_gaps: number;
  readonly min_e2e_scenarios: number;
};

export type LoopSkillPack = {
  readonly pack_id: string;
  readonly roles: { readonly [R in LoopRole]: RoleSkill };
  readonly rubric: readonly RubricRow[];
  readonly convergence: ConvergencePolicy;
  readonly domain_packs: readonly string[];
  readonly scenario_queries: readonly ScenarioQuery[];
};
