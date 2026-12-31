import { expect, test } from "bun:test";
import { LOOP_ROLES } from "../../../impl/p_ssot/ssot_invoke_contract/ssot_invoke_contract";

// DUMMY: ssot_invoke_contract declares inert types and constants only; executable body count is 0.
export const DUMMY = true;

test("declares the three loop roles", () => {
  expect([...LOOP_ROLES]).toEqual(["generator", "critic", "compiler"]);
});
