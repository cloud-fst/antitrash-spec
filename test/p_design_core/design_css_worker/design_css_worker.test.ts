import { expect, test } from "bun:test";
import { existsSync, mkdtempSync, readFileSync, rmSync, writeFileSync } from "node:fs";
import { tmpdir } from "node:os";
import { join } from "node:path";
import { runCssWorker } from "../../../impl/p_design_core/design_css_worker/design_css_worker";

test("compiles light, dark, and layout tokens into CSS custom properties via Style Dictionary", async () => {
  const dir = mkdtempSync(join(tmpdir(), "sd-worker-"));
  try {
    const outDir = join(dir, "out");
    const inputPath = join(dir, "in.json");
    writeFileSync(
      inputPath,
      JSON.stringify({
        build_dir: outDir,
        light_tokens: { color: { primary: { $value: "#1d4ed8", $type: "color" } } },
        dark_tokens: { color: { primary: { $value: "#93c5fd", $type: "color" } } },
        layout_tokens: { space: { "step-8": { $value: "8px", $type: "dimension" } } },
      }),
    );
    await runCssWorker(inputPath);
    expect(existsSync(join(outDir, "tokens.light.css"))).toBe(true);
    expect(existsSync(join(outDir, "tokens.dark.css"))).toBe(true);
    expect(existsSync(join(outDir, "tokens.layout.css"))).toBe(true);
    expect(readFileSync(join(outDir, "tokens.light.css"), "utf8")).toContain("--color-primary");
    expect(readFileSync(join(outDir, "tokens.dark.css"), "utf8")).toContain('[data-theme="dark"]');
  } finally {
    rmSync(dir, { recursive: true, force: true });
  }
});
