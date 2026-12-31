import { expect, test } from "bun:test";
import { REFERENCE_ARTIFACT_KINDS } from "../../../impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract";

// DUMMY: ssot_mcp_contract declares inert types and constants only; executable body count is 0.
export const DUMMY = true;

test("closes reference artifact kinds", () => {
  expect([...REFERENCE_ARTIFACT_KINDS]).toEqual(["domain_blueprint", "api_contract", "blackbox_trace", "wireframe_note"]);
});
