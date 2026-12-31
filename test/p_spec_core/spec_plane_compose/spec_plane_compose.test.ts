import { expect, test } from "bun:test";
import { mkdtempSync } from "node:fs";
import { tmpdir } from "node:os";
import { join } from "node:path";
import { commitVersion, getAxiomCatalog, getPage, getPageList, renderWireframe, saveCandidate, validateSpec } from "../../../impl/p_spec_core/spec_plane_compose/spec_plane_compose";

const setup = () => {
  const store_dir = mkdtempSync(join(tmpdir(), "core-"));
  const r = getPage({ store_dir, page_id: "admin_shell_d12" });
  if (!r.ok) throw new Error(r.message);
  return { store_dir, page_id: "admin_shell_d12", spec: structuredClone(r.stored.spec) as any };
};

test("validateSpec and catalog", () => {
  const { spec } = setup();
  expect(validateSpec(spec, ["iam_authz"]).status).toBe("PASS");
  expect(validateSpec(spec, ["nope"]).violations[0]?.rule_id).toBe("UNKNOWN_DOMAIN_PACK");
  expect(getAxiomCatalog().core_rules).toHaveLength(12);
});

test("candidate, render, and commit lifecycle", () => {
  const { store_dir, page_id, spec } = setup();
  expect(renderWireframe({ store_dir, page_id, spec: null, view: "auto" })).toMatchObject({ ok: true, source: "builtin_fixture" });
  spec.spatial.zones[0].label = "Header";
  const saved = saveCandidate({ store_dir, page_id, base_version: 0, spec, domain_packs: ["iam_authz"], e2e_scenarios: [], audit: [] });
  if (!saved.ok) throw new Error(saved.message);
  const id = saved.candidate.candidate_id;
  const r = renderWireframe({ store_dir, page_id, spec: null, view: "auto" });
  expect(r).toMatchObject({ ok: true, source: "candidate", candidate_id: id });
  expect(r.ok && r.html).toContain('data-diff="changed"');
  expect(commitVersion({ store_dir, page_id, candidate_id: "x", reviewer: "me" })).toMatchObject({ code: "CANDIDATE_MISMATCH" });
  expect(commitVersion({ store_dir, page_id, candidate_id: id, reviewer: "me" })).toMatchObject({ ok: true, version: 1 });
  expect(getPage({ store_dir, page_id })).toMatchObject({ stored: { version: 1, origin: "committed" } });
  expect(saveCandidate({ store_dir, page_id, base_version: 0, spec, domain_packs: ["iam_authz"], e2e_scenarios: [], audit: [] })).toMatchObject({ code: "STALE_BASE" });
  expect(getPageList(store_dir).page_ids).toEqual([page_id]);
});

test("maps store errors to failures", () => {
  const { store_dir } = setup();
  expect(getPage({ store_dir, page_id: "../x" })).toMatchObject({ ok: false, code: "INVALID_PAGE_ID" });
  expect(getPage({ store_dir, page_id: "missing" })).toMatchObject({ ok: false, code: "PAGE_NOT_FOUND" });
  expect(renderWireframe({ store_dir, page_id: "missing", spec: {}, view: "auto" })).toMatchObject({ code: "SPEC_INVALID" });
});
