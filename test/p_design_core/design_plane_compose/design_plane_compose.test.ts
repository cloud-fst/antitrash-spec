import { expect, test } from "bun:test";
import { mkdtempSync, rmSync } from "node:fs";
import { tmpdir } from "node:os";
import { join } from "node:path";
import {
  compileCss,
  generateTheme,
  proposeLayout,
  readCss,
  readKit,
  readLayout,
  readTheme,
} from "../../../impl/p_design_core/design_plane_compose/design_plane_compose";

test("end-to-end Line B flow: generateTheme -> proposeLayout -> compileCss -> read resources", async () => {
  const dir = mkdtempSync(join(tmpdir(), "design-compose-"));
  const specsDir = join(dir, "specs");
  const designDir = join(dir, "design");
  try {
    const t = generateTheme({ design_dir: designDir, seed_hex: "#1d4ed8", theme_id: "acme_theme" });
    expect(t.ok).toBe(true);
    expect(readTheme(designDir, "acme_theme").ok).toBe(true);

    const l = proposeLayout({
      specs_dir: specsDir,
      design_dir: designDir,
      page_id: "admin_shell_d12",
      layout_archetype: "dual_rail_shell",
    });
    expect(l.ok).toBe(true);
    expect(readLayout(designDir, "admin_shell_d12").ok).toBe(true);

    const c = await compileCss({ design_dir: designDir, theme_id: "acme_theme", page_id: "admin_shell_d12" });
    expect(c.ok).toBe(true);
    expect(readCss(designDir, "acme_theme").ok).toBe(true);

    const k = readKit(designDir, "kit_v1");
    expect(k.ok).toBe(false);
    if (!k.ok) expect(k.error.code).toBe("KIT_NOT_FOUND");
  } finally {
    rmSync(dir, { recursive: true, force: true });
  }
});
