import { expect, test } from "bun:test";
import { CORE_RULES, DOMAIN_PACK_RULES, DEFAULT_DOMAIN_PACKS } from "../../../impl/p_ssot/ssot_rule_catalog/ssot_rule_catalog";

// DUMMY: ssot_rule_catalog declares inert types and constants only; executable body count is 0.
export const DUMMY = true;

test("splits 12 core rules from 7 iam_authz rules", () => {
  expect(CORE_RULES).toHaveLength(12);
  expect(CORE_RULES.every((r) => r.rule_id.startsWith("CORE_"))).toBe(true);
  expect(DOMAIN_PACK_RULES.iam_authz).toHaveLength(7);
  expect([...DEFAULT_DOMAIN_PACKS]).toEqual(["iam_authz"]);
});
