import { expect, test } from "bun:test";
import { listScenarios, proposeStory, resolvePageScenarios } from "../../../impl/p_orchestrator/orch_plane_compose/orch_plane_compose";

const call = (page_id: string, max_rounds: number) => ({ request: { page_id, user_story: "s", max_rounds, reference_artifacts: [] }, paths: { store_dir: "/nonexistent-store", trace_path: "/nonexistent/t" } });

test("composed pipeline enforces pack bounds and store checks", async () => {
  expect(await proposeStory(call("p1", 100))).toMatchObject({ ok: false, code: "INVALID_MAX_ROUNDS" });
  expect(await proposeStory(call("../x", 1))).toMatchObject({ ok: false, code: "INVALID_PAGE_ID" });
});

test("lists scenarios or reports a typed failure", () => {
  expect(listScenarios({ category: "carbon" }).ok).toBe(true);
  expect(listScenarios({ category: "nope" as any })).toMatchObject({ ok: false, code: "INVALID_SCENARIO_QUERY" });
});

test("resolves page scenarios from a committed fixture page", () => {
  const got = resolvePageScenarios({
    store_dir: "/nonexistent-store",
    page_id: "admin_shell_d12",
    base_spec: null,
    draft_summary: null,
    round_index: 1,
    hotspot_zones: [],
    max_scenarios: 8,
  });
  expect(got.ok).toBe(true);
  if (got.ok) expect(got.scenarios.length).toBeLessThanOrEqual(12);
});
