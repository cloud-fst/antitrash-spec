import { expect, test } from "bun:test";
import {
  DEFAULT_MAX_SCENARIOS,
  GAP_KINDS,
  HARD_MAX_SCENARIOS,
  PAGE_TRAIT_KEYS,
  SCENARIO_CATEGORIES,
  SCENARIO_QUERY_CATEGORIES,
} from "../../../impl/p_ssot/ssot_scenario_query/ssot_scenario_query";

// DUMMY: ssot_scenario_query declares inert types and constants only; executable body count is 0.
export const DUMMY = true;

test("declares closed scenario categories, traits, gap kinds, and caps", () => {
  expect([...SCENARIO_CATEGORIES]).toEqual([
    "nng",
    "baymard",
    "carbon",
    "walkthrough",
    "combinatorial",
  ]);
  expect([...SCENARIO_QUERY_CATEGORIES]).toEqual([
    "nng",
    "baymard",
    "carbon",
    "walkthrough",
    "combinatorial",
    "all",
  ]);
  expect(PAGE_TRAIT_KEYS).toHaveLength(9);
  expect([...GAP_KINDS]).toEqual([
    "DEAD_END",
    "UNHANDLED_EDGE",
    "SILENT_FAIL",
    "STATE_LEAK",
  ]);
  expect(DEFAULT_MAX_SCENARIOS).toBe(8);
  expect(HARD_MAX_SCENARIOS).toBe(12);
});
