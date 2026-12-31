import { describe, expect, test } from "bun:test";
import { describeAxioms, runJudge } from "../../../impl/p_spec_core/spec_axiom_validate/spec_axiom_validate";
import { IAM_AUTHZ_PACK } from "../../../impl/p_spec_core/spec_pack_iam/spec_pack_iam";
import { readCommitted } from "../../../impl/p_spec_core/spec_store_read/spec_store_read";

const registry = { iam_authz: IAM_AUTHZ_PACK };
const load = (): any => structuredClone(readCommitted("/nonexistent-store", "admin_shell_d12")!.spec);
const flow = (s: any, id: string) => s.transitions.transitions.find((t: any) => t.transition_id === id);
const drop = (s: any, id: string) => {
  s.transitions.transitions = s.transitions.transitions.filter((t: any) => t.transition_id !== id);
};
const field = (s: any, key: string) => s.dictionary.fields.find((f: any) => f.field_key === key);
const st = (s: any) => s.discrete_states.zones[0].states;

const CASES: Record<string, [(s: any) => void, string]> = {
  CORE_SHELL_NO_REDECLARE: [(s) => (s.spatial.inherits_base_shell = true), "$.spatial.zones[0].component"],
  CORE_EDIT_REQUIRES_OVERLAY: [(s) => s.spatial.zones.forEach((z: any) => (z.component = "form_panel")), "$.transitions.transitions[9].actions"],
  CORE_WRITE_REQUIRES_VALIDATION: [(s) => delete field(s, "locale").validation_rule, "$.dictionary.fields[6].validation_rule"],
  CORE_EMPTY_REQUIRES_CTA: [(s) => delete st(s).empty.primary_cta, "$.discrete_states.zones[0].states.empty.primary_cta"],
  CORE_UNAVAILABLE_REQUIRES_RETRY_ASSERTIVE: [(s) => (st(s).error_unavailable.aria_live_mode = "polite"), "$.discrete_states.zones[0].states.error_unavailable.aria_live_mode"],
  CORE_DENIED_FORBIDS_RETRY: [(s) => (st(s).error_denied.has_manual_retry = true), "$.discrete_states.zones[0].states.error_denied.has_manual_retry"],
  CORE_DIRTY_DRAFT_ESCAPE_PAIR: [(s) => drop(s, "escape_editor_clean"), "$.transitions.transitions[18]"],
  CORE_DIRTY_DRAFT_CLOSE_PAIR: [(s) => (flow(s, "close_editor_dirty").guards = []), "$.transitions.transitions[16]"],
  CORE_DELETE_REQUIRES_CONFIRM: [(s) => (flow(s, "revoke_model").guards = []), "$.transitions.transitions[12].guards"],
  CORE_409_SPLITS_REVISION_CONFLICT: [(s) => drop(s, "conflict_business"), "$.transitions.transitions[13]"],
  CORE_FILTER_RESETS_ON_CONTEXT_CHANGE: [(s) => (s.navigation.url_search_params[0].reset_on_context_change = false), "$.navigation.url_search_params[0].reset_on_context_change"],
  CORE_CREATE_DECLARES_OUTBOUND_SHORTCUT: [(s) => delete s.navigation.outbound_shortcuts, "$.transitions.transitions[9]"],
};

describe("runJudge", () => {
  test("passes the D1.2 fixture", () => {
    expect(runJudge(load(), ["iam_authz"], registry)).toEqual({ status: "PASS", violations: [] });
  });

  test("covers every core rule", () => {
    expect(Object.keys(CASES).sort()).toEqual(describeAxioms(registry).core_rules.map((r) => r.rule_id).sort());
  });

  for (const [rule, [mutate, path]] of Object.entries(CASES)) {
    test(`${rule} fails with an exact path`, () => {
      const s = load();
      mutate(s);
      const r = runJudge(s, ["iam_authz"], registry);
      expect(r.status).toBe("FAIL");
      const hit = r.violations.find((x) => x.rule_id === rule);
      expect(hit?.json_path).toBe(path);
      expect(hit?.message.length).toBeGreaterThan(0);
    });
  }

  test("requires optimistic_lock_key on versioned writes", () => {
    const s = load();
    delete field(s, "model_draft").optimistic_lock_key;
    expect(runJudge(s, ["iam_authz"], registry).violations[0]?.json_path).toBe("$.dictionary.fields[8].optimistic_lock_key");
  });

  test("rejects unknown packs", () => {
    for (const name of ["wallet", "toString"]) {
      const r = runJudge(load(), [name], registry);
      expect(r.status).toBe("FAIL");
      expect(r.violations[0]).toMatchObject({ rule_id: "UNKNOWN_DOMAIN_PACK", json_path: "domainPacks" });
    }
  });

  test("runs only requested packs", () => {
    const s = load();
    delete field(s, "store_id").deny_behavior;
    s.transitions.transitions = s.transitions.transitions.filter(
      (t: any) => !["switch_store", "publish_schema", "apply_deny"].includes(t.trigger_id) || t.event === "http_409",
    );
    expect(runJudge(s, [], registry).status).toBe("PASS");
    expect(runJudge(s, ["iam_authz"], registry).status).toBe("FAIL");
  });

  test("dispatches a newly registered pack without core changes", () => {
    const wallet = {
      pack_id: "wallet",
      rules: [{ rule_id: "WALLET_X", axiom: "spatial" as const, summary: "x" }],
      vocabulary: { events: [], guards: [], actions: [] },
      evaluators: { WALLET_X: () => [{ rule_id: "WALLET_X", json_path: "$", message: "x" }] },
    };
    expect(runJudge(load(), ["iam_authz", "wallet"], { ...registry, wallet }).violations.map((x) => x.rule_id)).toEqual(["WALLET_X"]);
  });

  test("rejects malformed and dangling specs", () => {
    expect(runJudge({ nope: 1 }, [], registry).violations[0]?.rule_id).toBe("SCHEMA_INVALID");
    const s = load();
    s.discrete_states.zones.pop();
    expect(runJudge(s, ["iam_authz"], registry).violations[0]?.json_path).toBe("$.discrete_states.zones");
  });

  test("exports a JSON Schema catalog", () => {
    const c = describeAxioms(registry);
    expect((c.json_schema as any).required).toContain("spatial");
    expect(c.domain_packs[0]?.pack_id).toBe("iam_authz");
  });
});
