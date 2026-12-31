import { expect, test } from "bun:test";
import type { LoadLoopSkillPack } from "../../../impl/p_orchestrator/orch_skill_port/orch_skill_port";
import { loadLoopSkillPack } from "../../../impl/p_orchestrator/orch_skill_load/orch_skill_load";

// DUMMY: orch_skill_port declares types only; executable body count is 0.
export const DUMMY = true;

test("loader satisfies the port", () => {
  const load: LoadLoopSkillPack = loadLoopSkillPack;
  expect(load().pack_id).toBeString();
});
