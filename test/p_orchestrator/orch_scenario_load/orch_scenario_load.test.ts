import { expect, test } from "bun:test";
import {
  resolveScenarios,
  ScenarioError,
} from "../../../impl/p_orchestrator/orch_scenario_load/orch_scenario_load";

test("resolves every static, combinatorial, and unified all category with five-element scenarios", () => {
  for (const category of [
    "nng",
    "baymard",
    "carbon",
    "walkthrough",
    "combinatorial",
  ] as const) {
    const hits = resolveScenarios({ category });
    expect(hits.length).toBeGreaterThan(0);
    expect(hits.every((s) => s.category === category)).toBe(true);
    for (const s of hits) {
      expect(s.id.length).toBeGreaterThan(0);
      expect(s.axes.actor.length).toBeGreaterThan(0);
      expect(s.axes.action.length).toBeGreaterThan(0);
      expect(s.axes.chaos.length).toBeGreaterThan(0);
      expect(s.axes.guideline_ref.length).toBeGreaterThan(0);
      expect(s.precondition.length).toBeGreaterThan(0);
      expect(s.trigger.length).toBeGreaterThan(0);
      expect(s.expected_invariant.length).toBeGreaterThan(0);
      expect(s.common_trap.length).toBeGreaterThan(0);
    }
  }

  const allHits = resolveScenarios({ category: "all", max_scenarios: 8 });
  expect(allHits).toHaveLength(8);
});

test("filters by dimensions, limit, and max_scenarios", () => {
  expect(resolveScenarios({ category: "nng", limit: 2 })).toHaveLength(2);
  const hits = resolveScenarios({
    category: "combinatorial",
    dimensions: { actors: ["actor_power_user"] },
    max_scenarios: 4,
  });
  expect(hits.length).toBeGreaterThan(0);
  expect(hits.every((s) => s.axes.actor === "actor_power_user")).toBe(true);
});

test("fails loud on invalid categories, limits, caps, and rounds", () => {
  expect(() => resolveScenarios({ category: "toString" as any })).toThrow(
    ScenarioError
  );
  expect(() => resolveScenarios({ category: "nng", limit: 0 })).toThrow(
    ScenarioError
  );
  expect(() =>
    resolveScenarios({ category: "all", max_scenarios: 13 })
  ).toThrow(ScenarioError);
  expect(() => resolveScenarios({ category: "all", round_index: 0 })).toThrow(
    ScenarioError
  );
});
