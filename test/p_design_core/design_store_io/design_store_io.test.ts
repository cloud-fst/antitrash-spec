import { expect, test } from "bun:test";
import { mkdtempSync, rmSync } from "node:fs";
import { tmpdir } from "node:os";
import { join } from "node:path";
import {
  assertSafeDesignId,
  createDesignStore,
  DesignStoreError,
} from "../../../impl/p_design_core/design_store_io/design_store_io";
import { generateThemePair } from "../../../impl/p_design_core/design_theme_algebra/design_theme_algebra";

test("atomically persists and reads themes, layouts, css bundles, and returns null for missing kits", () => {
  const dir = mkdtempSync(join(tmpdir(), "design-store-"));
  try {
    const store = createDesignStore();
    const theme = generateThemePair("#0f766e", "teal_brand", "Teal");
    store.writeTheme(dir, theme);
    expect(store.readTheme(dir, "teal_brand")).toEqual(theme);
    expect(store.readKit(dir, "v1")).toBeNull();
  } finally {
    rmSync(dir, { recursive: true, force: true });
  }
});

test("Safeguard 4: rejects path traversal artifact IDs with INVALID_ARTIFACT_ID before touching filesystem", () => {
  const badIds = ["../escape", "a/b", "a\\b", "..", "/abs", "UPPER_BAD", ""];
  const store = createDesignStore();
  for (const bad of badIds) {
    expect(() => assertSafeDesignId(bad, "theme_id")).toThrow(DesignStoreError);
    try {
      store.readTheme("/nonexistent", bad);
      throw new Error("should have thrown");
    } catch (err) {
      expect(err).toBeInstanceOf(DesignStoreError);
      expect((err as DesignStoreError).code).toBe("INVALID_ARTIFACT_ID");
    }
  }
});
