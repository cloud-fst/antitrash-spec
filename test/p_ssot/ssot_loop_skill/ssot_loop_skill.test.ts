import { expect, test } from "bun:test";
import { PROMPT_SLOTS } from "../../../impl/p_ssot/ssot_loop_skill/ssot_loop_skill";

// DUMMY: ssot_loop_skill declares inert types and constants only; executable body count is 0.
export const DUMMY = true;

test("offers a reference_artifacts prompt slot", () => {
  expect(PROMPT_SLOTS).toContain("reference_artifacts");
});
