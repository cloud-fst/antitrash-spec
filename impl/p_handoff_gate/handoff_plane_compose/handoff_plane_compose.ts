import {
  forwardReadCss,
  forwardReadKit,
  forwardReadLayout,
  forwardReadTheme,
} from "../../connectors/p_conn_handoff_gate_design_core/handoff_design_forward/handoff_design_forward";
import { forwardReadSpec } from "../../connectors/p_conn_handoff_gate_spec_core/handoff_core_forward/handoff_core_forward";
import type {
  HandoffReadCall,
  HandoffReadResult,
  JoinVerifyCall,
  JoinVerifyResult,
  JoinViolation,
} from "../../p_ssot/ssot_handoff_contract/ssot_handoff_contract";
import type { Failure } from "../../p_ssot/ssot_mcp_contract/ssot_mcp_contract";
import { verifyJoin } from "../handoff_join_verify/handoff_join_verify";
import { createHandoffStore, HandoffStoreError } from "../handoff_store_io/handoff_store_io";

const STORE = createHandoffStore();

const fail = (code: string, message: string): Failure => ({
  ok: false,
  code,
  message,
  violations: [],
});

export function verifyHandoffJoin(call: JoinVerifyCall): JoinVerifyResult {
  const missing: JoinViolation[] = [];

  const page = forwardReadSpec({ store_dir: call.specs_dir, page_id: call.page_id });
  if (!page.ok) {
    missing.push({ code: "ARTIFACT_NOT_FOUND", path: "$.flow_spec", detail: page.message });
  }
  const theme = forwardReadTheme(call.design_dir, call.theme_id);
  if (!theme.ok) {
    missing.push({ code: "ARTIFACT_NOT_FOUND", path: "$.theme", detail: theme.error.message });
  }
  const layout = forwardReadLayout(call.design_dir, call.page_id);
  if (!layout.ok) {
    missing.push({ code: "ARTIFACT_NOT_FOUND", path: "$.layout_grid", detail: layout.error.message });
  }
  const css = forwardReadCss(call.design_dir, call.theme_id);
  if (!css.ok) {
    missing.push({ code: "ARTIFACT_NOT_FOUND", path: "$.css_manifest", detail: css.error.message });
  }

  let kit = null;
  if (call.kit_version) {
    const kitRes = forwardReadKit(call.design_dir, call.kit_version);
    if (!kitRes.ok) {
      missing.push({ code: "ARTIFACT_NOT_FOUND", path: "$.material_kit", detail: kitRes.error.message });
    } else {
      kit = kitRes.kit;
    }
  }

  if (missing.length > 0 || !page.ok || !theme.ok || !layout.ok || !css.ok) {
    return {
      ok: false,
      violations: missing,
      error: fail("ARTIFACT_NOT_FOUND", "One or more Line A / Line B artifacts are missing for join verification."),
    };
  }

  const verdict = verifyJoin({
    page_id: call.page_id,
    flow_version: String(page.stored.version),
    flow_spec: page.stored.spec,
    theme: theme.theme,
    layout_grid: layout.layout,
    css_manifest: css.manifest,
    material_kit: kit,
    verified_at: new Date().toISOString(),
  });

  if (!verdict.ok) {
    return verdict;
  }

  try {
    STORE.writeJoinRecord(call.handoff_dir, verdict.record);
  } catch (err) {
    const msg = err instanceof Error ? err.message : String(err);
    const code = err instanceof HandoffStoreError ? err.code : "HANDOFF_STORE_ERROR";
    return {
      ok: false,
      violations: [],
      error: fail(code, msg),
    };
  }

  return verdict;
}

export function readHandoffBundle(call: HandoffReadCall): HandoffReadResult {
  try {
    const bundle = STORE.readBundle(call.handoff_dir, call.page_id, call.version);
    if (!bundle) {
      return {
        ok: false,
        error: fail(
          "BUNDLE_NOT_FOUND",
          `No sealed FrontendHandoffBundle stored for ${call.page_id}/${call.version} (Phase II handoff seal deferred).`,
        ),
      };
    }
    return { ok: true, bundle };
  } catch (err) {
    const msg = err instanceof Error ? err.message : String(err);
    const code = err instanceof HandoffStoreError ? err.code : "HANDOFF_STORE_ERROR";
    return { ok: false, error: fail(code, msg) };
  }
}
