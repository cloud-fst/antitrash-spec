import { expect, test } from "bun:test";
import { existsSync, mkdtempSync, readFileSync } from "node:fs";
import { tmpdir } from "node:os";
import { join } from "node:path";
import { readCandidate, readCommitted } from "../../../impl/p_spec_core/spec_store_read/spec_store_read";
import { writeCandidate, writeVersion } from "../../../impl/p_spec_core/spec_store_write/spec_store_write";

test("round-trips a candidate and writes immutable versions", () => {
  const d = mkdtempSync(join(tmpdir(), "store-"));
  const spec: any = structuredClone(readCommitted(d, "admin_shell_d12")!.spec);
  spec.spatial.page_id = "p1";
  const diff = { page_id: "p1", entries: [], added_ids: [], changed_ids: [], removed_ids: [] };
  const c = { candidate_id: "c1", page_id: "p1", base_version: 0, spec, diff, domain_packs: [], e2e_scenarios: [], audit: [] };
  writeCandidate(d, c);
  expect(readCandidate(d, "p1")).toEqual(c);
  expect(existsSync(join(d, "p1", "spec_diff.json"))).toBe(true);
  const h = { page_id: "p1", from_version: 0, to_version: 1, candidate_id: "c1", reviewer: "r", diff, e2e_scenarios: [] };
  const path = writeVersion(d, spec, h);
  expect(JSON.parse(readFileSync(path, "utf8"))).toEqual(h);
  expect(readCommitted(d, "p1")).toMatchObject({ version: 1, origin: "committed" });
  expect(readCandidate(d, "p1")).toBeNull();
  expect(() => writeVersion(d, spec, h)).toThrow("already exists");
});
