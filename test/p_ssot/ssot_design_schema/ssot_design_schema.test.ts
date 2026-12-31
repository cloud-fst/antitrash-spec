import { expect, test } from "bun:test";
import {
  LAYOUT_ARCHETYPES,
  SPACING_STEPS,
  THEME_MODES,
} from "../../../impl/p_ssot/ssot_design_schema/ssot_design_schema";

// DUMMY: ssot_design_schema declares inert types and constants only; executable body count is 0.
export const DUMMY = true;

test("exports closed Open Props spacing steps, layout archetypes, and theme modes", () => {
  expect([...SPACING_STEPS]).toEqual([4, 8, 12, 16, 24, 32, 48]);
  expect([...LAYOUT_ARCHETYPES]).toEqual([
    "dual_rail_shell",
    "list_with_drawer",
    "troubleshooter_split",
  ]);
  expect([...THEME_MODES]).toEqual(["light", "dark"]);
});
