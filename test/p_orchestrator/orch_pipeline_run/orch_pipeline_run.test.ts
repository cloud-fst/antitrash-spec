import { expect, test } from "bun:test";
import { z } from "zod";
import {
  extractHotspotZones,
  extractPageTraits,
  runPipeline,
} from "../../../impl/p_orchestrator/orch_pipeline_run/orch_pipeline_run";
import { assemblePrompt } from "../../../impl/p_orchestrator/orch_prompt_assemble/orch_prompt_assemble";
import { resolveScenarios } from "../../../impl/p_orchestrator/orch_scenario_load/orch_scenario_load";
import { loadLoopSkillPack } from "../../../impl/p_orchestrator/orch_skill_load/orch_skill_load";

type LivingSpec = NonNullable<Parameters<typeof extractPageTraits>[0]>;
type ScenarioQuery = Parameters<typeof resolveScenarios>[0];

const usage = { tokens_in: 10, tokens_out: 5 };
const draft = {
  summary: "DRAFT_MARK create and edit drawer with filter",
  pages: [{ page_id: "p1", purpose: "x" }],
  zones: [{ zone_id: "z", purpose: "x", actions: ["save", "filter"] }],
  data_tables: [],
};
const gaps = (blocking: boolean, rubric_id = "flow_complete") => ({
  gaps: Array.from({ length: 5 }, (_, i) => ({
    gap_id: `g${i}`,
    kind: "DEAD_END",
    rubric_id,
    blocking,
    description: "GAP_MARK drawer save error",
  })),
});
const compiled = (page_id = "p1") => ({
  spec: { spatial: { page_id } },
  e2e_scenarios: [1, 2, 3].map((i) => ({
    scenario_id: `e${i}`,
    title: "t",
    steps: ["s"],
    expected: "x",
  })),
});
const violation = {
  rule_id: "CORE_DIRTY_DRAFT_CLOSE_PAIR",
  json_path: "$.spatial.zones[0]",
  message: "VIOLATION_MARK drawer close",
};
const call = (max_rounds: number | null = null): any => ({
  request: {
    page_id: "p1",
    user_story: "STORY_MARK",
    max_rounds,
    reference_artifacts: [
      { kind: "api_contract", source: "s", content: "ARTIFACT_MARK" },
    ],
  },
  paths: { store_dir: "/store", trace_path: "/trace" },
});

function setup(
  o: {
    blocking?: (r: number) => boolean;
    fail?: (r: number) => boolean;
    over?: any;
  } = {}
) {
  const seen: any[] = [];
  const saved: any[] = [];
  const queries: ScenarioQuery[] = [];
  const deps: any = {
    loadLoopSkillPack,
    resolveScenarios: (q: ScenarioQuery) => {
      queries.push(q);
      return resolveScenarios(q);
    },
    assemblePrompt,
    invoke: async (req: any) => {
      seen.push(req);
      const data = {
        generator: draft,
        critic: gaps(o.blocking?.(req.budget.round) ?? false),
        compiler: compiled(),
      }[req.role as string];
      expect(z.fromJSONSchema(req.json_schema).safeParse(data).success).toBe(
        true
      );
      return { ok: true, data, usage, latency_ms: 1, model_id: "mock" };
    },
    judge: () =>
      o.fail?.(seen.at(-1).budget.round)
        ? { status: "FAIL", violations: [violation] }
        : { status: "PASS", violations: [] },
    describeAxioms: () => ({
      json_schema: {
        $schema: "https://json-schema.org/draft/2020-12/schema",
        type: "object",
      },
      core_rules: [],
      domain_packs: [{ pack_id: "iam_authz", rules: [] }],
      default_domain_packs: [],
    }),
    readPage: () => ({
      ok: false,
      code: "PAGE_NOT_FOUND",
      message: "",
      violations: [],
    }),
    saveCandidate: (input: any) => (
      saved.push(input),
      { ok: true, candidate: { candidate_id: "c", ...input } }
    ),
    ...o.over,
  };
  return { deps, seen, saved, queries };
}

test("converges, isolates role contexts, and injects formatted five-element scenarios", async () => {
  const s = setup();
  const res = await runPipeline(call(), s.deps);
  expect(res).toMatchObject({ ok: true, status: "CONVERGED" });
  const [gen, critic, comp] = s.seen;
  expect(gen.user_prompt).toContain("ARTIFACT_MARK");
  expect(critic.user_prompt).toContain("DRAFT_MARK");
  expect(critic.user_prompt).toContain("Precondition:");
  expect(critic.user_prompt).toContain("Expected Invariant:");
  expect(critic.user_prompt).toContain("Common Trap:");
  expect(critic.user_prompt).not.toContain("STORY_MARK");
  expect(comp.user_prompt).toContain("GAP_MARK");
  expect(comp.user_prompt).not.toContain("ARTIFACT_MARK");
  expect(s.seen.map((r) => r.budget.tokens_used)).toEqual([0, 15, 30]);
  expect(s.saved[0]).toMatchObject({
    base_version: 0,
    domain_packs: ["iam_authz"],
  });
  expect(s.queries).toHaveLength(1);
  expect(s.queries[0]?.round_index).toBe(1);
  expect(s.queries[0]?.page_traits?.has_write).toBe(true);
});

test("feeds violations, blocking gaps, and hotspot_zones into Round 2 scenario resolution", async () => {
  const s = setup({ fail: (r) => r === 1, blocking: (r) => r === 1 });
  const res: any = await runPipeline(call(), s.deps);
  expect(res.candidate.audit.map((a: any) => a.converged)).toEqual([
    false,
    true,
  ]);
  expect(s.seen[3].user_prompt).toContain("VIOLATION_MARK");
  expect(s.seen[3].user_prompt).toContain("GAP_MARK");
  expect(s.queries).toHaveLength(2);
  expect(s.queries[0]?.round_index).toBe(1);
  expect(s.queries[0]?.hotspot_zones).toEqual([]);
  expect(s.queries[1]?.round_index).toBe(2);
  expect(s.queries[1]?.hotspot_zones).toContain("drawer");
  expect(s.queries[1]?.hotspot_zones).toContain("core_dirty_draft_close_pair");
});

test("Safeguard 2: extractPageTraits prevents zero-signal read-only false positives on new drafts", () => {
  const zeroSignalDraft = {
    summary: "Workspace overview dashboard",
    pages: [{ page_id: "p_home", purpose: "overview" }],
    zones: [{ zone_id: "main", purpose: "summary cards", actions: ["open"] }],
    data_tables: [],
  };
  const zeroTraits = extractPageTraits(null, zeroSignalDraft);
  expect(zeroTraits.is_read_only).toBe(false);
  expect(zeroTraits.has_write).toBe(false);

  const explicitReadOnlyDraft = {
    summary: "Read-only audit changelog viewer",
    pages: [{ page_id: "p_audit", purpose: "audit inspection" }],
    zones: [{ zone_id: "main", purpose: "log_viewer", actions: ["inspect"] }],
    data_tables: [],
  };
  const roTraits = extractPageTraits(null, explicitReadOnlyDraft);
  expect(roTraits.is_read_only).toBe(true);
  expect(roTraits.has_write).toBe(false);

  const readOnlyBaseSpec: LivingSpec = {
    schema_version: "1",
    spatial: {
      page_id: "p_ro",
      title: "Metrics",
      route_pattern: "/metrics",
      inherits_base_shell: true,
      zones: [
        {
          zone_id: "z_table",
          component: "data_table",
          label: "Metrics",
          elements: [{ element_id: "e1", kind: "table", label: "Table" }],
        },
      ],
    },
    dictionary: {
      fields: [
        {
          field_key: "metric_name",
          zone_id: "z_table",
          access_mode: "read",
          cap_code: "PUBLIC",
          fallback_display: "-",
        },
      ],
    },
    discrete_states: { zones: [] },
    transitions: { transitions: [] },
    navigation: {
      required_context: [],
      url_search_params: [],
      cold_start_invariant: {
        on_empty_context: "not_applicable",
        max_url_replaces: 0,
      },
    },
  };
  const baseRoTraits = extractPageTraits(readOnlyBaseSpec, zeroSignalDraft);
  expect(baseRoTraits.is_read_only).toBe(true);
});

test("extractHotspotZones returns sorted unique tags from violations and gaps", () => {
  const zones = extractHotspotZones([violation], gaps(true).gaps as any);
  expect(zones).toEqual([...new Set(zones)].sort());
  expect(zones).toContain("drawer");
  expect(zones).toContain("spatial");
  expect(zones).toContain("flow_complete");
});

test("honors max_rounds", async () => {
  const s = setup({ blocking: () => true });
  const res: any = await runPipeline(call(2), s.deps);
  expect(res).toMatchObject({
    ok: false,
    status: "EXHAUSTED",
    last_candidate: compiled().spec,
  });
  expect(res.audit).toHaveLength(2);
  expect(s.seen).toHaveLength(6);
  expect(s.saved).toHaveLength(0);
  expect(await runPipeline(call(6), s.deps)).toMatchObject({
    code: "INVALID_MAX_ROUNDS",
  });
});

test("rubric decides whether a gap can block", async () => {
  const base = setup();
  const invoke = async (req: any) =>
    req.role === "critic"
      ? {
          ok: true,
          data: gaps(true, "feedback_clear"),
          usage,
          latency_ms: 1,
          model_id: "m",
        }
      : base.deps.invoke(req);
  expect((await runPipeline(call(), { ...base.deps, invoke })).ok).toBe(true);
});

test("aborts on gateway, store, and config failures", async () => {
  const gw = setup({
    over: {
      invoke: async () => ({
        ok: false,
        code: "BUDGET_EXCEEDED",
        message: "spent",
        usage,
      }),
    },
  });
  expect(await runPipeline(call(), gw.deps)).toMatchObject({
    status: "ABORTED",
    code: "BUDGET_EXCEEDED",
  });
  const bad = setup({
    over: {
      readPage: () => ({
        ok: false,
        code: "INVALID_PAGE_ID",
        message: "x",
        violations: [],
      }),
    },
  });
  expect(await runPipeline(call(), bad.deps)).toMatchObject({
    code: "INVALID_PAGE_ID",
  });
  const pack = setup({
    over: {
      loadLoopSkillPack: () => ({
        ...loadLoopSkillPack(),
        domain_packs: ["nope"],
      }),
    },
  });
  expect(await runPipeline(call(), pack.deps)).toMatchObject({
    code: "UNKNOWN_DOMAIN_PACK",
  });
});
