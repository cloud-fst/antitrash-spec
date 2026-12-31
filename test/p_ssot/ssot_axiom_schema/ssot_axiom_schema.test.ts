import { expect, test } from "bun:test";
import { DISCRETE_STATES, ZONE_COMPONENTS } from "../../../impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema";

// DUMMY: ssot_axiom_schema declares inert types and constants only; executable body count is 0.
export const DUMMY = true;

test("closes the five discrete states", () => {
  expect([...DISCRETE_STATES]).toEqual(["loading", "empty", "ready", "error_denied", "error_unavailable"]);
  expect(ZONE_COMPONENTS).toContain("overlay_drawer");
});
