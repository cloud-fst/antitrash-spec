import { expect, test } from "bun:test";
import {
  assemblePrompt,
  PromptError,
} from "../../../impl/p_orchestrator/orch_prompt_assemble/orch_prompt_assemble";
import { resolveScenarios } from "../../../impl/p_orchestrator/orch_scenario_load/orch_scenario_load";
import { loadLoopSkillPack } from "../../../impl/p_orchestrator/orch_skill_load/orch_skill_load";

const pack: any = structuredClone(loadLoopSkillPack());
pack.roles.critic = {
  system_prompt: "custom policy",
  user_template: "R{{round}} {{draft}}",
  temperature: 0.3,
};

test("takes policy and template from the pack", () => {
  expect(
    assemblePrompt(pack, "critic", { round: 2, draft: "{{round}} $&" })
  ).toEqual({
    role: "critic",
    system_prompt: "custom policy",
    user_prompt: "R2 {{round}} $&",
    temperature: 0.3,
  });
});

test("Safeguard 1: formats five-element scenarios for Critic without legacy fields", () => {
  const builtin = loadLoopSkillPack();
  const scenarios = resolveScenarios({ category: "all", max_scenarios: 3 });
  const assembled = assemblePrompt(builtin, "critic", {
    round: 1,
    draft: "SAMPLE_DRAFT",
    scenarios: scenarios as any,
    rubric: builtin.rubric as any,
  });
  expect(assembled.user_prompt).toContain("Axes: actor=");
  expect(assembled.user_prompt).toContain("Precondition:");
  expect(assembled.user_prompt).toContain("Trigger:");
  expect(assembled.user_prompt).toContain("Expected Invariant:");
  expect(assembled.user_prompt).toContain("Common Trap:");
  expect(assembled.user_prompt).not.toContain("scenario_id");
});

test("refuses slots outside the role context", () => {
  expect(() => assemblePrompt(pack, "critic", { round: 1 })).toThrow(
    PromptError
  );
  expect(() => assemblePrompt(pack, "poet" as any, {})).toThrow(PromptError);
});
