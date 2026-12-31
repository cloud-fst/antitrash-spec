import { expect, test } from "bun:test";
import { mkdtempSync, writeFileSync } from "node:fs";
import { tmpdir } from "node:os";
import { join } from "node:path";
import { listPages, readCandidate, readCommitted, SpecStoreError } from "../../../impl/p_spec_core/spec_store_read/spec_store_read";

const dir = () => mkdtempSync(join(tmpdir(), "store-"));

test("serves the built-in fixture and nothing else from an empty store", () => {
  const d = dir();
  expect(readCommitted(d, "admin_shell_d12")).toMatchObject({ version: 0, origin: "builtin_fixture" });
  expect(readCommitted(d, "other")).toBeNull();
  expect(readCandidate(d, "other")).toBeNull();
  expect(listPages(d)).toEqual(["admin_shell_d12"]);
});

test("rejects traversal and corrupt files", () => {
  const d = dir();
  expect(() => readCommitted(d, "../etc")).toThrow(SpecStoreError);
  writeFileSync(join(d, "bad.spec.json"), "{");
  expect(() => readCommitted(d, "bad")).toThrow("Cannot read");
});
