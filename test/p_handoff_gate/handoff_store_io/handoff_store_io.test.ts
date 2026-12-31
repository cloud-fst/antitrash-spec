import { expect, test } from "bun:test";
import { mkdtempSync, rmSync } from "node:fs";
import { tmpdir } from "node:os";
import { join } from "node:path";
import {
  assertSafeHandoffId,
  createHandoffStore,
  HandoffStoreError,
} from "../../../impl/p_handoff_gate/handoff_store_io/handoff_store_io";

test("atomically persists and reads join records and returns null for unsealed bundles", () => {
  const dir = mkdtempSync(join(tmpdir(), "handoff-store-"));
  try {
    const store = createHandoffStore();
    const rec = {
      join_id: "join_0123456789abcdef",
      page_id: "orders_page",
      flow_version: "1",
      theme_id: "acme_theme",
      kit_status: "DEFERRED_PHASE_II" as const,
      verified_at: "2026-12-30T00:00:00.000Z",
      artifact_hashes: {
        flow_spec_sha256: "a".repeat(64),
        theme_light_sha256: "b".repeat(64),
        theme_dark_sha256: "c".repeat(64),
        layout_grid_sha256: "d".repeat(64),
        css_manifest_sha256: "e".repeat(64),
        material_kit_sha256: null,
      },
    };
    store.writeJoinRecord(dir, rec);
    expect(store.readJoinRecord(dir, "orders_page", rec.join_id)).toEqual(rec);
    expect(store.readBundle(dir, "orders_page", "1")).toBeNull();
  } finally {
    rmSync(dir, { recursive: true, force: true });
  }
});

test("Safeguard 4: rejects path traversal IDs with INVALID_ARTIFACT_ID before filesystem access", () => {
  const store = createHandoffStore();
  for (const bad of ["../x", "a/b", "a\\b", "..", ""]) {
    expect(() => assertSafeHandoffId(bad, "page_id")).toThrow(HandoffStoreError);
    try {
      store.readBundle("/nonexistent", bad, "1");
      throw new Error("should have thrown");
    } catch (err) {
      expect(err).toBeInstanceOf(HandoffStoreError);
      expect((err as HandoffStoreError).code).toBe("INVALID_ARTIFACT_ID");
    }
  }
});
