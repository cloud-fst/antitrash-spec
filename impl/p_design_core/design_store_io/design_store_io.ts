import { existsSync, mkdirSync, readFileSync, renameSync, writeFileSync } from "node:fs";
import { join } from "node:path";
import type {
  CssBundleManifestSpec,
  LayoutGridSpec,
  MaterialKitSpec,
  ThemePairRecord,
} from "../../p_ssot/ssot_design_schema/ssot_design_schema";
import type { DesignStore } from "../design_core_port/design_core_port";

const SAFE_DESIGN_ID_RE = /^[a-z0-9][a-z0-9._-]{0,63}$/;

export class DesignStoreError extends Error {
  constructor(
    readonly code: string,
    message: string,
  ) {
    super(message);
    this.name = "DesignStoreError";
  }
}

export function assertSafeDesignId(id: string, field: string): string {
  if (
    typeof id !== "string" ||
    !SAFE_DESIGN_ID_RE.test(id) ||
    id.includes("..") ||
    id.includes("/") ||
    id.includes("\\")
  ) {
    throw new DesignStoreError(
      "INVALID_ARTIFACT_ID",
      `Invalid ${field} "${String(id)}": must match ${SAFE_DESIGN_ID_RE.source} with no traversal segments.`,
    );
  }
  return id;
}

function atomicWriteText(targetPath: string, content: string): void {
  const tmpPath = `${targetPath}.${process.pid}.${Date.now()}.tmp`;
  writeFileSync(tmpPath, content, "utf8");
  renameSync(tmpPath, targetPath);
}

function readJsonOrNull<T>(targetPath: string, label: string): T | null {
  if (!existsSync(targetPath)) return null;
  try {
    return JSON.parse(readFileSync(targetPath, "utf8")) as T;
  } catch {
    throw new DesignStoreError("ARTIFACT_CORRUPT", `Failed to parse stored ${label} at ${targetPath}.`);
  }
}

export function createDesignStore(): DesignStore {
  return {
    writeTheme(designDir: string, theme: ThemePairRecord): void {
      const safeId = assertSafeDesignId(theme.theme_id, "theme_id");
      const dir = join(designDir, "themes");
      mkdirSync(dir, { recursive: true });
      atomicWriteText(join(dir, `${safeId}.json`), `${JSON.stringify(theme, null, 2)}\n`);
    },

    readTheme(designDir: string, themeId: string): ThemePairRecord | null {
      const safeId = assertSafeDesignId(themeId, "theme_id");
      return readJsonOrNull<ThemePairRecord>(join(designDir, "themes", `${safeId}.json`), "theme");
    },

    writeLayout(designDir: string, layout: LayoutGridSpec): void {
      const safeId = assertSafeDesignId(layout.page_id, "page_id");
      const dir = join(designDir, "layouts");
      mkdirSync(dir, { recursive: true });
      atomicWriteText(join(dir, `${safeId}.json`), `${JSON.stringify(layout, null, 2)}\n`);
    },

    readLayout(designDir: string, pageId: string): LayoutGridSpec | null {
      const safeId = assertSafeDesignId(pageId, "page_id");
      return readJsonOrNull<LayoutGridSpec>(join(designDir, "layouts", `${safeId}.json`), "layout");
    },

    writeCssBundle(
      designDir: string,
      themeId: string,
      manifest: CssBundleManifestSpec,
      files: Readonly<Record<string, string>>,
    ): void {
      const safeId = assertSafeDesignId(themeId, "theme_id");
      const dir = join(designDir, "css", safeId);
      mkdirSync(dir, { recursive: true });
      for (const [name, text] of Object.entries(files)) {
        const safeName = assertSafeDesignId(name, "css_file");
        atomicWriteText(join(dir, safeName), text);
      }
      atomicWriteText(join(dir, "manifest.json"), `${JSON.stringify(manifest, null, 2)}\n`);
    },

    readCssManifest(designDir: string, themeId: string): CssBundleManifestSpec | null {
      const safeId = assertSafeDesignId(themeId, "theme_id");
      return readJsonOrNull<CssBundleManifestSpec>(join(designDir, "css", safeId, "manifest.json"), "css manifest");
    },

    readKit(designDir: string, kitVersion: string): MaterialKitSpec | null {
      const safeVer = assertSafeDesignId(kitVersion, "kit_version");
      return readJsonOrNull<MaterialKitSpec>(join(designDir, "kits", `${safeVer}.json`), "material kit");
    },
  };
}
