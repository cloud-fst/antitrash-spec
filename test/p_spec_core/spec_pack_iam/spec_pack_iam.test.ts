import { expect, test } from "bun:test";
import { IAM_AUTHZ_PACK } from "../../../impl/p_spec_core/spec_pack_iam/spec_pack_iam";
import { readCommitted } from "../../../impl/p_spec_core/spec_store_read/spec_store_read";

const load = (): any => structuredClone(readCommitted("/nonexistent-store", "admin_shell_d12")!.spec);
const flow = (s: any, id: string) => s.transitions.transitions.find((t: any) => t.transition_id === id);

const CASES: Record<string, [(s: any) => void, string]> = {
  IAM_NONPUBLIC_REQUIRES_DENY_BEHAVIOR: [(s) => delete s.dictionary.fields[1].deny_behavior, "$.dictionary.fields[1].deny_behavior"],
  IAM_DENY_LOCKS_BACKGROUND_REQUESTS: [(s) => (s.dictionary.fields[1].denied_background_requests = 2), "$.dictionary.fields[1].denied_background_requests"],
  IAM_EMPTY_CTA_REQUIRES_CAP: [(s) => delete s.discrete_states.zones[0].states.empty.primary_cta.required_cap, "$.discrete_states.zones[0].states.empty.primary_cta.required_cap"],
  IAM_DIRTY_DRAFT_SWITCH_STORE_PAIR: [(s) => (flow(s, "switch_store_dirty").next_state = "loading"), "$.transitions.transitions[20]"],
  IAM_SCHEMA_CHANGE_REQUIRES_IMPACT_PREVIEW: [(s) => (flow(s, "publish_schema").guards = []), "$.transitions.transitions[10].guards"],
  IAM_DENY_REQUIRES_SELF_LOCKOUT_SIMULATE: [(s) => (flow(s, "apply_deny").guards = []), "$.transitions.transitions[11].guards"],
  IAM_STORE_EMPTY_RENDERS_IN_PLACE: [(s) => (s.navigation.cold_start_invariant.max_url_replaces = 1), "$.navigation.cold_start_invariant"],
};

test("every iam_authz rule has a failing case", () => {
  expect(Object.keys(CASES).sort()).toEqual(IAM_AUTHZ_PACK.rules.map((r) => r.rule_id).sort());
});

for (const [rule, [mutate, path]] of Object.entries(CASES)) {
  test(`${rule} passes the fixture and fails the mutation`, () => {
    const evaluate = IAM_AUTHZ_PACK.evaluators[rule]!;
    const s = load();
    expect(evaluate(s)).toEqual([]);
    mutate(s);
    const [hit] = evaluate(s);
    expect(hit).toMatchObject({ rule_id: rule, json_path: path });
    expect(hit!.message.length).toBeGreaterThan(0);
  });
}
