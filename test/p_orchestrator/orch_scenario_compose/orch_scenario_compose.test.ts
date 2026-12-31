import { expect, test } from "bun:test";
import type { ScenarioBank } from "../../../impl/p_orchestrator/orch_scenario_port/orch_scenario_port";
import {
  composeScenarios,
  ScenarioQueryError,
} from "../../../impl/p_orchestrator/orch_scenario_compose/orch_scenario_compose";
import baymardRaw from "../../../impl/p_orchestrator/orch_scenario_load/baymard.json";
import carbonRaw from "../../../impl/p_orchestrator/orch_scenario_load/carbon.json";
import combinatorialRaw from "../../../impl/p_orchestrator/orch_scenario_load/combinatorial.json";
import nngRaw from "../../../impl/p_orchestrator/orch_scenario_load/nng.json";
import walkthroughRaw from "../../../impl/p_orchestrator/orch_scenario_load/walkthrough.json";

type PageTraits = NonNullable<Parameters<typeof composeScenarios>[1]["page_traits"]>;
const DEFAULT_MAX_SCENARIOS = 8;
const HARD_MAX_SCENARIOS = 12;

const BANK = {
  static_banks: {
    nng: nngRaw,
    baymard: baymardRaw,
    carbon: carbonRaw,
    walkthrough: walkthroughRaw,
  },
  combinatorial: combinatorialRaw,
} as unknown as ScenarioBank;

const FULL_CRUD_TRAITS: PageTraits = {
  is_read_only: false,
  has_write: true,
  has_delete: true,
  has_drawer: true,
  has_filter: true,
  has_pagination: true,
  depends_on_store: true,
  has_schema_evolution: true,
  has_deny_policy: true,
};

const READ_ONLY_TRAITS: PageTraits = {
  is_read_only: true,
  has_write: false,
  has_delete: false,
  has_drawer: false,
  has_filter: true,
  has_pagination: true,
  depends_on_store: false,
  has_schema_evolution: false,
  has_deny_policy: false,
};

const NON_STORE_TRAITS: PageTraits = {
  is_read_only: false,
  has_write: true,
  has_delete: false,
  has_drawer: true,
  has_filter: true,
  has_pagination: false,
  depends_on_store: false,
  has_schema_evolution: false,
  has_deny_policy: false,
};

test("is bit-identical across repeated calls with identical inputs", () => {
  const query = {
    category: "all" as const,
    page_traits: FULL_CRUD_TRAITS,
    round_index: 2,
    hotspot_zones: ["drawer", "store"],
    max_scenarios: 8,
  };
  const first = composeScenarios(BANK, query);
  const second = composeScenarios(BANK, query);
  expect(JSON.stringify(first)).toBe(JSON.stringify(second));
  expect(first).toHaveLength(8);
});

test("enforces default cap (8) and hard cap (12) and unique ids", () => {
  const defaultOut = composeScenarios(BANK, {
    category: "all",
    page_traits: FULL_CRUD_TRAITS,
  });
  expect(defaultOut.length).toBeLessThanOrEqual(DEFAULT_MAX_SCENARIOS);
  expect(new Set(defaultOut.map((s) => s.id)).size).toBe(defaultOut.length);

  const maxOut = composeScenarios(BANK, {
    category: "all",
    page_traits: FULL_CRUD_TRAITS,
    max_scenarios: HARD_MAX_SCENARIOS,
  });
  expect(maxOut.length).toBeLessThanOrEqual(HARD_MAX_SCENARIOS);
  expect(maxOut.length).toBe(HARD_MAX_SCENARIOS);
  expect(new Set(maxOut.map((s) => s.id)).size).toBe(maxOut.length);
});

test("prunes write, delete, 409, and double-submit scenarios on read-only traits", () => {
  const results = composeScenarios(BANK, {
    category: "all",
    page_traits: READ_ONLY_TRAITS,
    max_scenarios: 12,
  });
  expect(results.length).toBeGreaterThan(0);
  for (const s of results) {
    const joined = `${s.id} ${s.axes.action} ${s.axes.chaos}`.toLowerCase();
    expect(joined).not.toContain("create_submit");
    expect(joined).not.toContain("inline_edit_save");
    expect(joined).not.toContain("destructive_delete");
    expect(joined).not.toContain("conflict_409");
    expect(joined).not.toContain("double_submit");
    expect(joined).not.toContain("partial_batch_fail_207");
  }
});

test("prunes store-backed and schema-evolution scenarios when depends_on_store is false", () => {
  const results = composeScenarios(BANK, {
    category: "all",
    page_traits: NON_STORE_TRAITS,
    max_scenarios: 12,
  });
  expect(results.length).toBeGreaterThan(0);
  for (const s of results) {
    const joined = `${s.id} ${s.axes.action} ${s.axes.chaos}`.toLowerCase();
    expect(joined).not.toContain("schema_skew_422");
    expect(joined).not.toContain("store_schema_migrate");
    expect(joined).not.toContain("store-sync");
    expect(joined).not.toContain("multitab-conflict-409");
  }
});

test("rotates scenario selection between Round 1 and Round 2 deterministically", () => {
  const r1 = composeScenarios(BANK, {
    category: "all",
    page_traits: FULL_CRUD_TRAITS,
    round_index: 1,
    max_scenarios: 8,
  });
  const r2 = composeScenarios(BANK, {
    category: "all",
    page_traits: FULL_CRUD_TRAITS,
    round_index: 2,
    max_scenarios: 8,
  });
  expect(r1.map((s) => s.id)).not.toEqual(r2.map((s) => s.id));
});

test("elevates hotspot-matching scenarios on Round 3+", () => {
  const drawerFocus = composeScenarios(BANK, {
    category: "nng",
    page_traits: FULL_CRUD_TRAITS,
    round_index: 3,
    hotspot_zones: ["drawer", "A3"],
    max_scenarios: 3,
  });
  const paginationFocus = composeScenarios(BANK, {
    category: "nng",
    page_traits: FULL_CRUD_TRAITS,
    round_index: 3,
    hotspot_zones: ["pagination", "filter"],
    max_scenarios: 3,
  });
  expect(drawerFocus.map((s) => s.id)).toContain("nng-h03-user-control-exit");
  expect(paginationFocus.map((s) => s.id)).toContain("nng-h07-flexibility-efficiency");
  expect(drawerFocus.map((s) => s.id)).not.toEqual(paginationFocus.map((s) => s.id));
});

test("Safeguard 3: returns empty safely on empty pruned axis and spills quota to static banks in all mode", () => {
  const emptyComb = composeScenarios(BANK, {
    category: "combinatorial",
    dimensions: { actors: ["nonexistent_actor_axis"] },
    max_scenarios: 6,
  });
  expect(emptyComb).toEqual([]);

  const zeroCombBank: ScenarioBank = {
    static_banks: BANK.static_banks,
    combinatorial: {
      actors: [],
      actions: BANK.combinatorial.actions,
      chaos: BANK.combinatorial.chaos,
      guideline_lenses: BANK.combinatorial.guideline_lenses,
      redline_combinations: [],
    },
  };
  const spilled = composeScenarios(zeroCombBank, {
    category: "all",
    page_traits: FULL_CRUD_TRAITS,
    max_scenarios: 8,
  });
  expect(spilled).toHaveLength(8);
  expect(spilled.every((s) => s.category !== "combinatorial")).toBe(true);
});

test("fails loud with ScenarioQueryError on invalid inputs", () => {
  expect(() =>
    composeScenarios(BANK, { category: "unknown" as any })
  ).toThrow(ScenarioQueryError);
  expect(() =>
    composeScenarios(BANK, { category: "all", max_scenarios: 0 })
  ).toThrow(ScenarioQueryError);
  expect(() =>
    composeScenarios(BANK, { category: "all", max_scenarios: HARD_MAX_SCENARIOS + 1 })
  ).toThrow(ScenarioQueryError);
  expect(() =>
    composeScenarios(BANK, { category: "all", max_scenarios: 2.5 })
  ).toThrow(ScenarioQueryError);
  expect(() =>
    composeScenarios(BANK, { category: "nng", limit: 0 })
  ).toThrow(ScenarioQueryError);
  expect(() =>
    composeScenarios(BANK, { category: "all", round_index: 0 })
  ).toThrow(ScenarioQueryError);
});
