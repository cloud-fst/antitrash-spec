import { expect, test } from "bun:test";
import {
  loadLoopSkillPack,
  parseLoopSkillPack,
  SkillPackError,
} from "../../../impl/p_orchestrator/orch_skill_load/orch_skill_load";

test("loads the built-in pack with unified all scenario query and five-element critic policy", () => {
  const pack = loadLoopSkillPack();
  expect(Object.keys(pack.roles)).toEqual(["generator", "critic", "compiler"]);
  expect(pack.convergence).toMatchObject({
    min_gaps: 5,
    max_gaps: 10,
    min_e2e_scenarios: 3,
  });
  expect(pack.scenario_queries).toEqual([
    { category: "all", max_scenarios: 8 },
  ]);
  expect(pack.roles.critic.system_prompt).toContain("expected_invariant");
  expect(pack.roles.critic.system_prompt).toContain("common_trap");
});

test("rejects broken packs and invalid scenario caps", () => {
  const a: any = structuredClone(loadLoopSkillPack());
  a.roles.critic.user_template = "{{nope}}";
  expect(() => parseLoopSkillPack(a)).toThrow(SkillPackError);

  const b: any = structuredClone(loadLoopSkillPack());
  b.roles.generator.user_template = "{{user_story}}";
  expect(() => parseLoopSkillPack(b)).toThrow("reference_artifacts");

  const c: any = structuredClone(loadLoopSkillPack());
  c.convergence.default_max_rounds = 99;
  expect(() => parseLoopSkillPack(c)).toThrow("round bounds");

  const d: any = structuredClone(loadLoopSkillPack());
  d.scenario_queries = [{ category: "all", max_scenarios: 13 }];
  expect(() => parseLoopSkillPack(d)).toThrow(SkillPackError);

  const e: any = structuredClone(loadLoopSkillPack());
  e.scenario_queries = [{ category: "invalid_cat", max_scenarios: 4 }];
  expect(() => parseLoopSkillPack(e)).toThrow(SkillPackError);
});
