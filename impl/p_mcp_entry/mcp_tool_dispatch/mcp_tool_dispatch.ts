/** Registers Phase I dual-track MCP tools plus legacy spec_* thin aliases through 1-to-1 connectors. */

import type { McpServer } from "@modelcontextprotocol/sdk/server/mcp.js";
import type { CallToolResult } from "@modelcontextprotocol/sdk/types.js";
import { z } from "zod";
import {
  forwardCompileCss,
  forwardGenerateTheme,
  forwardProposeLayout,
} from "../../connectors/p_conn_mcp_entry_design_core/mcp_design_forward/mcp_design_forward";
import { forwardVerifyJoin } from "../../connectors/p_conn_mcp_entry_handoff_gate/mcp_handoff_forward/mcp_handoff_forward";
import {
  forwardGetRun,
  forwardProposeStory,
  forwardRecordExternalRound,
  forwardResolvePageScenarios,
  forwardResumeRun,
  forwardStartRun,
} from "../../connectors/p_conn_mcp_entry_orchestrator/mcp_orch_forward/mcp_orch_forward";
import {
  forwardCommitVersion,
  forwardRenderWireframe,
  forwardValidateSpec,
} from "../../connectors/p_conn_mcp_entry_spec_core/mcp_core_forward/mcp_core_forward";
import type { JsonValue } from "../../p_ssot/ssot_axiom_schema/ssot_axiom_schema";
import { LAYOUT_ARCHETYPES } from "../../p_ssot/ssot_design_schema/ssot_design_schema";
import { REFERENCE_ARTIFACT_KINDS, type EntryContext } from "../../p_ssot/ssot_mcp_contract/ssot_mcp_contract";
import { DEFAULT_DOMAIN_PACKS } from "../../p_ssot/ssot_rule_catalog/ssot_rule_catalog";
import { GAP_KINDS } from "../../p_ssot/ssot_scenario_query/ssot_scenario_query";
import { PLAYGROUND_MAX_ROUNDS, RUN_MODES, SAFE_ID_PATTERN } from "../../p_ssot/ssot_run_state/ssot_run_state";
import { publishPreview } from "../mcp_preview_serve/mcp_preview_serve";

const text = z.string().min(1);
const safeId = z.string().regex(new RegExp(SAFE_ID_PATTERN));
const specJson = z.union([z.record(z.string(), z.unknown()), z.string()]).describe("Living Spec as a JSON object or a JSON string.");
const jsonish = z.union([z.record(z.string(), z.unknown()), z.array(z.unknown()), z.string()]);
const view = z.enum(["auto", "committed", "candidate"]);
const refArtifactsSchema = z.array(z.strictObject({ kind: z.enum(REFERENCE_ARTIFACT_KINDS), source: text, content: text })).optional();

const reply = (body: unknown, isError = false): CallToolResult => ({ content: [{ type: "text", text: JSON.stringify(body, null, 2) }], isError });
const result = (body: { readonly ok: boolean }): CallToolResult => reply(body, !body.ok);

class InputError extends Error {}

function decode(input: z.infer<typeof specJson> | z.infer<typeof jsonish>, field: string): JsonValue {
  if (typeof input !== "string") return input as JsonValue;
  try {
    return JSON.parse(input) as JsonValue;
  } catch (err) {
    throw new InputError(`${field} is not valid JSON: ${(err as Error).message}`);
  }
}

function tool<S extends z.ZodRawShape>(
  server: McpServer,
  name: string,
  description: string,
  inputSchema: S,
  run: (args: z.infer<z.ZodObject<S>>) => CallToolResult | Promise<CallToolResult>,
) {
  const handler = async (args: z.infer<z.ZodObject<S>>): Promise<CallToolResult> => {
    try {
      return await run(args);
    } catch (err) {
      const code = err instanceof InputError ? "INVALID_INPUT" : "INTERNAL_ERROR";
      const message = err instanceof Error ? err.message : String(err);
      if (code === "INTERNAL_ERROR") console.error(`[mcp] ${name} failed: ${message}`);
      return reply({ ok: false, code, message }, true);
    }
  };
  server.registerTool(name, { description, inputSchema }, handler as never);
}

export function registerTools(server: McpServer, ctx: EntryContext): void {
  const { store_dir } = ctx.paths;
  const runsDir = ctx.runs_dir ?? ctx.paths.runs_dir ?? "var/runs";
  const designDir = ctx.design_dir ?? "var/design";
  const handoffDir = ctx.handoff_dir ?? "var/handoff";

  // Shared zero-bypass commit gate (Safeguard 3: Separation of Duties).
  const handleCommitVersion = (args: {
    readonly page_id: string;
    readonly candidate_id: string;
    readonly reviewer: string;
    readonly human_signoff_ref?: string;
  }): CallToolResult => {
    const signoff = typeof args.human_signoff_ref === "string" ? args.human_signoff_ref.trim() : "";
    if (signoff.length === 0) {
      return reply(
        {
          ok: false,
          code: "ERR_MISSING_HUMAN_SIGNOFF",
          message: "human_signoff_ref is mandatory for Separation of Duties and cannot be bypassed.",
        },
        true,
      );
    }
    return result(
      forwardCommitVersion({
        store_dir,
        page_id: args.page_id,
        candidate_id: args.candidate_id,
        reviewer: args.reviewer,
        human_signoff_ref: signoff,
      }),
    );
  };

  // --- Canonical Line A (Flow & FSM) tools ---
  tool(
    server,
    "flow_propose_story",
    "Run the Line A adversarial loop with round snapshots and persistent FSM state (sync or async).",
    {
      page_id: text,
      user_story: text,
      max_rounds: z.number().int().min(1).optional(),
      domain_packs: z.array(text).optional(),
      reference_artifacts: refArtifactsSchema,
      mode: z.enum(RUN_MODES).optional(),
      max_tokens_budget: z.number().int().min(1).optional(),
    },
    async (a) =>
      result(
        await forwardStartRun({
          request: {
            page_id: a.page_id,
            user_story: a.user_story,
            max_rounds: a.max_rounds ?? null,
            reference_artifacts: a.reference_artifacts ?? [],
            domain_packs: a.domain_packs,
            mode: a.mode,
            max_tokens_budget: a.max_tokens_budget,
          },
          paths: ctx.paths,
          runs_dir: runsDir,
          preview_dir: ctx.preview_dir,
          mode: a.mode ?? "sync",
          max_tokens_budget: a.max_tokens_budget,
        }),
      ),
  );

  tool(
    server,
    "flow_validate",
    "Run the deterministic five-axiom judge on a Living Spec.",
    { spec_json: specJson, domain_packs: z.array(text).optional() },
    (a) => reply(forwardValidateSpec({ spec: decode(a.spec_json, "spec_json"), domain_packs: a.domain_packs ?? DEFAULT_DOMAIN_PACKS })),
  );

  tool(
    server,
    "flow_resolve_scenarios",
    "Resolve bounded page scenarios for one Cursor-as-Brain round.",
    {
      page_id: safeId,
      base_spec: specJson.optional(),
      draft_summary: jsonish.optional(),
      round_index: z.number().int().min(1),
      hotspot_zones: z.array(text).optional(),
      max_scenarios: z.number().int().min(1).max(12).optional(),
    },
    (a) =>
      result(
        forwardResolvePageScenarios({
          store_dir,
          page_id: a.page_id,
          base_spec: a.base_spec === undefined ? null : decode(a.base_spec, "base_spec"),
          draft_summary: a.draft_summary === undefined ? null : decode(a.draft_summary, "draft_summary"),
          round_index: a.round_index,
          hotspot_zones: a.hotspot_zones ?? [],
          max_scenarios: a.max_scenarios ?? 8,
        }),
      ),
  );

  tool(
    server,
    "flow_record_round",
    "Judge, diff, and persist one externally driven Cursor-as-Brain round.",
    {
      run_id: safeId.optional(),
      page_id: safeId,
      round_index: z.number().int().min(1).max(PLAYGROUND_MAX_ROUNDS),
      candidate_spec: specJson,
      critic_gaps: z.array(z.strictObject({ gap_id: text, kind: z.enum(GAP_KINDS), rubric_id: text, blocking: z.boolean(), description: text })),
      domain_packs: z.array(text).optional(),
      e2e_scenarios: z.array(z.strictObject({ scenario_id: text, title: text, steps: z.array(text).min(1), expected: text })).optional(),
    },
    (a) => {
      const recorded = forwardRecordExternalRound({
        request: {
          run_id: a.run_id ?? null,
          page_id: a.page_id,
          round_index: a.round_index,
          candidate_spec: decode(a.candidate_spec, "candidate_spec"),
          critic_gaps: a.critic_gaps,
          domain_packs: a.domain_packs ?? [...DEFAULT_DOMAIN_PACKS],
          e2e_scenarios: a.e2e_scenarios ?? [],
        },
        paths: ctx.paths,
        runs_dir: runsDir,
        preview_dir: ctx.preview_dir,
      });
      if (!recorded.ok) return result(recorded);
      return reply({ ...recorded, preview_url: `${ctx.preview_origin}/preview/${recorded.page_id}` });
    },
  );

  tool(
    server,
    "flow_commit_version",
    "Commit a human-reviewed Living Spec candidate (requires explicit human_signoff_ref).",
    {
      page_id: text,
      candidate_id: text,
      reviewer: text,
      human_signoff_ref: z.string().optional(),
    },
    (a) => handleCommitVersion(a),
  );

  tool(
    server,
    "workflow_get_run",
    "Query persisted FSM state and checkpoint of a Line A run.",
    { run_id: text },
    (a) => result(forwardGetRun({ runs_dir: runsDir, run_id: a.run_id })),
  );

  tool(
    server,
    "workflow_resume_run",
    "Resume a paused, failed, or crash-zombie run from its last completed round checkpoint.",
    { run_id: text, mode: z.enum(RUN_MODES).optional() },
    async (a) =>
      result(
        await forwardResumeRun({
          runs_dir: runsDir,
          preview_dir: ctx.preview_dir,
          paths: ctx.paths,
          run_id: a.run_id,
          mode: a.mode,
        }),
      ),
  );

  // --- Canonical Line B (Design Core) tools ---
  tool(
    server,
    "design_generate_theme",
    "Deterministically derive WCAG AA light and dark ThemeTokenSpec pair via HCT and Culori.",
    {
      seed_hex: text,
      theme_id: text,
      brand_name: text.optional(),
    },
    (a) =>
      result(
        forwardGenerateTheme({
          design_dir: designDir,
          seed_hex: a.seed_hex,
          theme_id: a.theme_id,
          brand_name: a.brand_name,
        }),
      ),
  );

  tool(
    server,
    "design_propose_layout",
    "Propose and deterministically lint an Open Props LayoutGridSpec aligned 1:1 with a committed Living Spec.",
    {
      page_id: text,
      layout_archetype: z.enum(LAYOUT_ARCHETYPES),
    },
    (a) =>
      result(
        forwardProposeLayout({
          specs_dir: store_dir,
          design_dir: designDir,
          page_id: a.page_id,
          layout_archetype: a.layout_archetype,
        }),
      ),
  );

  tool(
    server,
    "design_compile_css",
    "Compile a stored theme (and optional layout) through an isolated Style Dictionary subprocess.",
    {
      theme_id: text,
      page_id: text.optional(),
    },
    async (a) =>
      result(
        await forwardCompileCss({
          design_dir: designDir,
          theme_id: a.theme_id,
          page_id: a.page_id,
        }),
      ),
  );

  // --- Canonical Handoff Gate tool ---
  tool(
    server,
    "handoff_verify_join",
    "Deterministically verify cross-track alignment between Line A LivingSpec and Line B theme/layout/CSS artifacts.",
    {
      page_id: text,
      theme_id: text,
      kit_version: text.optional(),
    },
    (a) =>
      result(
        forwardVerifyJoin({
          specs_dir: store_dir,
          design_dir: designDir,
          handoff_dir: handoffDir,
          page_id: a.page_id,
          theme_id: a.theme_id,
          kit_version: a.kit_version,
        }),
      ),
  );

  // --- Legacy thin aliases (backwards compatibility; zero bypass on Separation of Duties) ---
  tool(
    server,
    "spec_propose_story",
    "Legacy alias for running the Line A adversarial loop and storing a converged candidate.",
    {
      page_id: text,
      user_story: text,
      max_rounds: z.number().int().min(1).optional(),
      reference_artifacts: refArtifactsSchema,
    },
    async (a) =>
      result(
        await forwardProposeStory({
          request: {
            page_id: a.page_id,
            user_story: a.user_story,
            max_rounds: a.max_rounds ?? null,
            reference_artifacts: a.reference_artifacts ?? [],
          },
          paths: ctx.paths,
        }),
      ),
  );

  tool(
    server,
    "spec_validate",
    "Legacy alias for flow_validate.",
    { spec_json: specJson, domain_packs: z.array(text).optional() },
    (a) => reply(forwardValidateSpec({ spec: decode(a.spec_json, "spec_json"), domain_packs: a.domain_packs ?? DEFAULT_DOMAIN_PACKS })),
  );

  tool(
    server,
    "spec_render_wireframe",
    "Compile a grayscale wireframe and return its file path and preview URL.",
    { page_id: text, spec_json: specJson.optional(), view: view.optional() },
    (a) => {
      const chosen = a.view ?? "auto";
      const r = forwardRenderWireframe({ store_dir, page_id: a.page_id, spec: a.spec_json === undefined ? null : decode(a.spec_json, "spec_json"), view: chosen });
      if (!r.ok) return result(r);
      return reply({ ok: true, page_id: r.page_id, source: r.source, candidate_id: r.candidate_id, ...publishPreview(ctx, r, chosen) });
    },
  );

  tool(
    server,
    "spec_commit_version",
    "Legacy alias for flow_commit_version (enforces mandatory human_signoff_ref).",
    {
      page_id: text,
      candidate_id: text,
      reviewer: text,
      human_signoff_ref: z.string().optional(),
    },
    (a) => handleCommitVersion(a),
  );
}
