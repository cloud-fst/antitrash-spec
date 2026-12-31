import { expect, test } from "bun:test";
import { JOIN_VIOLATION_CODES } from "../../../impl/p_ssot/ssot_handoff_contract/ssot_handoff_contract";

// DUMMY: ssot_handoff_contract declares inert types and constants only; executable body count is 0.
export const DUMMY = true;

test("exports closed cross-track join violation codes", () => {
  expect(JOIN_VIOLATION_CODES).toContain("FLOW_VERSION_DRIFT");
  expect(JOIN_VIOLATION_CODES).toContain("ZONE_MISSING_IN_LAYOUT");
  expect(JOIN_VIOLATION_CODES).toContain("MISSING_SEMANTIC_TOKEN");
});
