import { expect, test } from "bun:test";
import { mkdtempSync, rmSync } from "node:fs";
import { tmpdir } from "node:os";
import { join } from "node:path";
import {
  readHandoffBundle,
  verifyHandoffJoin,
} from "../../../impl/p_handoff_gate/handoff_plane_compose/handoff_plane_compose";

test("returns ARTIFACT_NOT_FOUND when Line B artifacts are absent and BUNDLE_NOT_FOUND when unsealed", () => {
  const dir = mkdtempSync(join(tmpdir(), "handoff-compose-"));
  try {
    const j = verifyHandoffJoin({
      specs_dir: join(dir, "specs"),
      design_dir: join(dir, "design"),
      handoff_dir: join(dir, "handoff"),
      page_id: "admin_shell_d12",
      theme_id: "missing_theme",
    });
    expect(j.ok).toBe(false);
    if (!j.ok) {
      expect(j.violations.some((v) => v.code === "ARTIFACT_NOT_FOUND")).toBe(true);
    }

    const b = readHandoffBundle({
      handoff_dir: join(dir, "handoff"),
      page_id: "admin_shell_d12",
      version: "1",
    });
    expect(b.ok).toBe(false);
    if (!b.ok) expect(b.error.code).toBe("BUNDLE_NOT_FOUND");
  } finally {
    rmSync(dir, { recursive: true, force: true });
  }
});
