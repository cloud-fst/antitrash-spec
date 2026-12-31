import { createHash } from "node:crypto";
import { mkdtempSync, readFileSync, rmSync, writeFileSync } from "node:fs";
import { tmpdir } from "node:os";
import { dirname, join, resolve } from "node:path";
import { fileURLToPath } from "node:url";
import type {
  CssBundleManifestSpec,
  CssFileEntry,
  LayoutGridSpec,
  ThemeTokenSpec,
} from "../../p_ssot/ssot_design_schema/ssot_design_schema";
import type { CssCompileOutput, CssCompileRequest } from "../design_core_port/design_core_port";

const DEFAULT_TIMEOUT_MS = 15_000;
const CUSTOM_PROP_DECL_RE = /^\s*--[a-z0-9-]+\s*:/i;
const HARDCODED_COLOR_RE = /#[0-9a-f]{3,8}\b|\brgba?\s*\(|\bhsla?\s*\(/i;
const CROSS_PLANE_IMPORT_RE = /@import\s+["']?(?:url\()?["']?(?:\.\.|\/|impl\/|proto\/|p_)/i;
const TOKEN_NAME_RE = /^\s*(--[a-z0-9-]+)\s*:/i;

export class CssCompileError extends Error {
  constructor(
    readonly code: string,
    message: string,
  ) {
    super(message);
    this.name = "CssCompileError";
  }
}

function sha256(text: string): string {
  return createHash("sha256").update(text, "utf8").digest("hex");
}

function themeToTokens(spec: ThemeTokenSpec): Record<string, unknown> {
  const color: Record<string, { $value: string; $type: string }> = {};
  for (const [role, hex] of Object.entries(spec.semantic_roles)) {
    color[role.replace(/_/g, "-")] = { $value: hex, $type: "color" };
  }
  return { color };
}

function layoutToTokens(layout: LayoutGridSpec): Record<string, unknown> {
  const space: Record<string, { $value: string; $type: string }> = {};
  for (const step of layout.spacing_scale) {
    space[`step-${step}`] = { $value: `${step}px`, $type: "dimension" };
  }
  const zone: Record<string, Record<string, { $value: string; $type: string }>> = {};
  for (const z of layout.zones) {
    const key = z.zone_id.replace(/[^a-z0-9-]/gi, "-").toLowerCase();
    zone[key] = {
      padding: { $value: `${z.padding}px`, $type: "dimension" },
      gap: { $value: `${z.gap}px`, $type: "dimension" },
      "max-width": { $value: `${z.max_width_ch}ch`, $type: "dimension" },
      elevation: { $value: `${z.elevation_level}`, $type: "number" },
    };
  }
  return { space, zone };
}

export function lintCompiledCss(cssText: string): {
  readonly hardcoded_colors: number;
  readonly cross_plane_imports: number;
} {
  let hardcodedColors = 0;
  let crossPlaneImports = 0;
  const stripped = cssText.replace(/\/\*[\s\S]*?\*\//g, "");
  for (const rawLine of stripped.split(/\r?\n/)) {
    const line = rawLine.trim();
    if (line.length === 0) continue;
    if (CROSS_PLANE_IMPORT_RE.test(line)) {
      crossPlaneImports += 1;
    }
    if (!CUSTOM_PROP_DECL_RE.test(line) && HARDCODED_COLOR_RE.test(line)) {
      hardcodedColors += 1;
    }
  }
  return {
    hardcoded_colors: hardcodedColors,
    cross_plane_imports: crossPlaneImports,
  };
}

function extractTokens(cssText: string): readonly string[] {
  const names = new Set<string>();
  for (const line of cssText.split(/\r?\n/)) {
    const m = TOKEN_NAME_RE.exec(line);
    if (m && m[1]) {
      names.add(m[1]);
    }
  }
  return [...names].sort();
}

function defaultWorkerScript(): string {
  const here = dirname(fileURLToPath(import.meta.url));
  return resolve(here, "../design_css_worker/design_css_worker.ts");
}

export async function compileCssBundle(req: CssCompileRequest): Promise<CssCompileOutput> {
  const timeoutMs = req.timeout_ms ?? DEFAULT_TIMEOUT_MS;
  const tempDir = mkdtempSync(join(tmpdir(), "antitrash-sd-"));
  const outDir = join(tempDir, "out");
  const inputPath = join(tempDir, "input.json");
  const workerPath = req.worker_script_override ?? defaultWorkerScript();

  try {
    const payload = {
      build_dir: outDir,
      light_tokens: themeToTokens(req.theme.light),
      dark_tokens: themeToTokens(req.theme.dark),
      layout_tokens: req.layout ? layoutToTokens(req.layout) : undefined,
    };
    writeFileSync(inputPath, `${JSON.stringify(payload)}\n`, "utf8");

    const proc = Bun.spawn([process.execPath, workerPath, inputPath], {
      stdout: "pipe",
      stderr: "pipe",
    });

    let timedOut = false;
    const timer = setTimeout(() => {
      timedOut = true;
      try {
        proc.kill("SIGKILL");
      } catch {
        // Process already terminated.
      }
    }, timeoutMs);

    const exitCode = await proc.exited;
    clearTimeout(timer);

    if (timedOut) {
      throw new CssCompileError(
        "CSS_COMPILE_TIMEOUT",
        `Style Dictionary subprocess exceeded hard timeout of ${timeoutMs}ms and was killed with SIGKILL.`,
      );
    }

    const stderrText = await new Response(proc.stderr).text();
    if (exitCode !== 0) {
      throw new CssCompileError(
        "CSS_COMPILE_SUBPROCESS_FAILED",
        `Style Dictionary worker exited with code ${exitCode}: ${stderrText.trim() || "unknown error"}.`,
      );
    }

    const expectedFiles = req.layout
      ? ["tokens.light.css", "tokens.dark.css", "tokens.layout.css"]
      : ["tokens.light.css", "tokens.dark.css"];

    const filesMap: Record<string, string> = {};
    const manifestFiles: CssFileEntry[] = [];
    const allTokens = new Set<string>();
    let totalHardcoded = 0;
    let totalCrossPlane = 0;

    for (const fileName of expectedFiles) {
      const content = readFileSync(join(outDir, fileName), "utf8");
      const lint = lintCompiledCss(content);
      totalHardcoded += lint.hardcoded_colors;
      totalCrossPlane += lint.cross_plane_imports;
      for (const tok of extractTokens(content)) {
        allTokens.add(tok);
      }
      filesMap[fileName] = content;
      manifestFiles.push({
        path: fileName,
        sha256: sha256(content),
      });
    }

    const passed = totalHardcoded === 0 && totalCrossPlane === 0;
    if (!passed) {
      throw new CssCompileError(
        "CSS_POST_LINT_FAILED",
        `Compiled CSS failed post-lint: hardcoded_colors=${totalHardcoded}, cross_plane_imports=${totalCrossPlane}.`,
      );
    }

    const manifest: CssBundleManifestSpec = {
      schema_version: "1.0.0",
      theme_id: req.theme.theme_id,
      files: manifestFiles,
      tokens_exported: [...allTokens].sort(),
      lint_audit: {
        hardcoded_colors: totalHardcoded,
        cross_plane_imports: totalCrossPlane,
        passed: true,
      },
    };

    return {
      manifest,
      files: filesMap,
    };
  } finally {
    rmSync(tempDir, { recursive: true, force: true });
  }
}
