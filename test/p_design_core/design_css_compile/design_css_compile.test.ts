import { expect, test } from "bun:test";
import { mkdtempSync, rmSync, writeFileSync } from "node:fs";
import { tmpdir } from "node:os";
import { join } from "node:path";
import {
  compileCssBundle,
  CssCompileError,
  lintCompiledCss,
} from "../../../impl/p_design_core/design_css_compile/design_css_compile";
import { generateThemePair } from "../../../impl/p_design_core/design_theme_algebra/design_theme_algebra";

test("compiles CSS in isolated subprocess and passes post-lint with SHA-256 digests", async () => {
  const theme = generateThemePair("#1d4ed8", "brand_main", "Brand Main");
  const out = await compileCssBundle({ theme });
  expect(out.manifest.lint_audit.passed).toBe(true);
  expect(out.manifest.lint_audit.hardcoded_colors).toBe(0);
  expect(out.manifest.lint_audit.cross_plane_imports).toBe(0);
  expect(out.manifest.tokens_exported).toContain("--color-primary");
  expect(out.manifest.tokens_exported).toContain("--color-surface");
  expect(out.manifest.files).toHaveLength(2);
  expect(out.manifest.files[0]!.sha256).toHaveLength(64);
});

test("lintCompiledCss catches hardcoded colors outside custom properties and cross-plane imports", () => {
  const badCss = `@import "../p_spec_core/bad.css";\n.card { color: #ff0000; }\n:root {\n  --color-ok: #ffffff;\n}\n`;
  const lint = lintCompiledCss(badCss);
  expect(lint.hardcoded_colors).toBe(1);
  expect(lint.cross_plane_imports).toBe(1);
});

test("Safeguard 4: kills hung subprocess with SIGKILL on timeout and cleans temp files", async () => {
  const dir = mkdtempSync(join(tmpdir(), "hang-worker-"));
  const hangScript = join(dir, "hang.ts");
  writeFileSync(hangScript, "await new Promise(() => {});\n", "utf8");
  try {
    const theme = generateThemePair("#1d4ed8", "hang_test", "Hang");
    let caught: unknown = null;
    try {
      await compileCssBundle({
        theme,
        timeout_ms: 150,
        worker_script_override: hangScript,
      });
    } catch (err) {
      caught = err;
    }
    expect(caught).toBeInstanceOf(CssCompileError);
    expect((caught as CssCompileError).code).toBe("CSS_COMPILE_TIMEOUT");
  } finally {
    rmSync(dir, { recursive: true, force: true });
  }
});
