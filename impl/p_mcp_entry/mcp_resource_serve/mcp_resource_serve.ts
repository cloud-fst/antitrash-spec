/** Registers Phase I dual-track spec:// MCP resources plus legacy aliases. */

import { ResourceTemplate, type McpServer } from "@modelcontextprotocol/sdk/server/mcp.js";
import { ErrorCode, McpError, type ReadResourceResult } from "@modelcontextprotocol/sdk/types.js";
import {
  forwardReadCss,
  forwardReadLayout,
  forwardReadTheme,
} from "../../connectors/p_conn_mcp_entry_design_core/mcp_design_forward/mcp_design_forward";
import { forwardReadHandoff } from "../../connectors/p_conn_mcp_entry_handoff_gate/mcp_handoff_forward/mcp_handoff_forward";
import {
  forwardGetRun,
  forwardListScenarios,
} from "../../connectors/p_conn_mcp_entry_orchestrator/mcp_orch_forward/mcp_orch_forward";
import {
  forwardGetAxiomCatalog,
  forwardGetPage,
  forwardGetPageList,
} from "../../connectors/p_conn_mcp_entry_spec_core/mcp_core_forward/mcp_core_forward";
import type { EntryContext } from "../../p_ssot/ssot_mcp_contract/ssot_mcp_contract";
import { SCENARIO_CATEGORIES, type ScenarioCategory } from "../../p_ssot/ssot_scenario_query/ssot_scenario_query";

const mimeType = "application/json";
const body = (uri: URL, value: unknown): ReadResourceResult => ({ contents: [{ uri: uri.href, mimeType, text: JSON.stringify(value, null, 2) }] });
const one = (v: string | string[] | undefined): string => (Array.isArray(v) ? v.join("/") : (v ?? ""));

export function registerResources(server: McpServer, ctx: EntryContext): void {
  const { store_dir } = ctx.paths;
  const runsDir = ctx.runs_dir ?? ctx.paths.runs_dir ?? "var/runs";
  const designDir = ctx.design_dir ?? "var/design";
  const handoffDir = ctx.handoff_dir ?? "var/handoff";

  const readPageResource = (uri: URL, pageId: string): ReadResourceResult => {
    const r = forwardGetPage({ store_dir, page_id: pageId });
    if (!r.ok) throw new McpError(ErrorCode.InvalidParams, `${r.code}: ${r.message}`);
    return body(uri, r.stored.spec);
  };

  const readScenarioResource = (uri: URL, category: string): ReadResourceResult => {
    const r = forwardListScenarios({ category: category as ScenarioCategory });
    if (!r.ok) throw new McpError(ErrorCode.InvalidParams, `${r.code}: ${r.message}`);
    return body(uri, r.scenarios);
  };

  // --- Canonical Line A resources ---
  server.registerResource(
    "flow_pages",
    new ResourceTemplate("spec://flow/pages/{page_id}", {
      list: () => ({ resources: forwardGetPageList(store_dir).page_ids.map((id) => ({ uri: `spec://flow/pages/${id}`, name: id, mimeType })) }),
    }),
    { description: "Committed Living Spec of one page (canonical Line A URI).", mimeType },
    (uri, vars) => readPageResource(uri, one(vars.page_id)),
  );

  server.registerResource(
    "flow_axioms",
    "spec://flow/axioms/schema",
    { description: "Living Spec JSON Schema and rule catalog (canonical Line A URI).", mimeType },
    (uri) => body(uri, forwardGetAxiomCatalog()),
  );

  server.registerResource(
    "flow_scenarios",
    new ResourceTemplate("spec://flow/scenarios/{category}", {
      list: () => ({ resources: SCENARIO_CATEGORIES.map((c) => ({ uri: `spec://flow/scenarios/${c}`, name: c, mimeType })) }),
    }),
    { description: "UX flow scenarios of one category (canonical Line A URI).", mimeType },
    (uri, vars) => readScenarioResource(uri, one(vars.category)),
  );

  // --- Canonical Line B resources ---
  server.registerResource(
    "design_themes",
    new ResourceTemplate("spec://design/themes/{theme_id}", { list: undefined }),
    { description: "Stored WCAG AA light and dark ThemeTokenSpec pair.", mimeType },
    (uri, vars) => {
      const r = forwardReadTheme(designDir, one(vars.theme_id));
      if (!r.ok) throw new McpError(ErrorCode.InvalidParams, `${r.error.code}: ${r.error.message}`);
      return body(uri, r.theme);
    },
  );

  server.registerResource(
    "design_layouts",
    new ResourceTemplate("spec://design/layouts/{page_id}", { list: undefined }),
    { description: "Stored Open Props LayoutGridSpec for one page.", mimeType },
    (uri, vars) => {
      const r = forwardReadLayout(designDir, one(vars.page_id));
      if (!r.ok) throw new McpError(ErrorCode.InvalidParams, `${r.error.code}: ${r.error.message}`);
      return body(uri, r.layout);
    },
  );

  server.registerResource(
    "design_css",
    new ResourceTemplate("spec://design/css/{theme_id}", { list: undefined }),
    { description: "Stored Style Dictionary CssBundleManifestSpec for one theme.", mimeType },
    (uri, vars) => {
      const r = forwardReadCss(designDir, one(vars.theme_id));
      if (!r.ok) throw new McpError(ErrorCode.InvalidParams, `${r.error.code}: ${r.error.message}`);
      return body(uri, r.manifest);
    },
  );

  // --- Canonical Handoff & Run Status resources ---
  server.registerResource(
    "handoff_bundles",
    new ResourceTemplate("spec://handoff/{page_id}/{version}", { list: undefined }),
    { description: "Sealed FrontendHandoffBundle (Phase II bundle seal; returns BUNDLE_NOT_FOUND when unsealed).", mimeType },
    (uri, vars) => {
      const r = forwardReadHandoff({
        handoff_dir: handoffDir,
        page_id: one(vars.page_id),
        version: one(vars.version),
      });
      if (!r.ok) throw new McpError(ErrorCode.InvalidParams, `${r.error.code}: ${r.error.message}`);
      return body(uri, r.bundle);
    },
  );

  server.registerResource(
    "run_status",
    new ResourceTemplate("spec://runs/{run_id}/status", { list: undefined }),
    { description: "Persisted FSM status and checkpoint of a Line A workflow run.", mimeType },
    (uri, vars) => {
      const r = forwardGetRun({ runs_dir: runsDir, run_id: one(vars.run_id) });
      if (!r.ok) throw new McpError(ErrorCode.InvalidParams, `${r.error.code}: ${r.error.message}`);
      return body(uri, r.run);
    },
  );

  // --- Legacy aliases (backwards compatibility) ---
  server.registerResource(
    "pages",
    new ResourceTemplate("spec://pages/{page_id}", {
      list: () => ({ resources: forwardGetPageList(store_dir).page_ids.map((id) => ({ uri: `spec://pages/${id}`, name: id, mimeType })) }),
    }),
    { description: "Committed Living Spec of one page (legacy alias).", mimeType },
    (uri, vars) => readPageResource(uri, one(vars.page_id)),
  );

  server.registerResource(
    "axioms",
    "spec://axioms/schema",
    { description: "Living Spec JSON Schema and rule catalog (legacy alias).", mimeType },
    (uri) => body(uri, forwardGetAxiomCatalog()),
  );

  server.registerResource(
    "scenarios",
    new ResourceTemplate("spec://scenarios/{category}", {
      list: () => ({ resources: SCENARIO_CATEGORIES.map((c) => ({ uri: `spec://scenarios/${c}`, name: c, mimeType })) }),
    }),
    { description: "UX flow scenarios of one category (legacy alias).", mimeType },
    (uri, vars) => readScenarioResource(uri, one(vars.category)),
  );
}
