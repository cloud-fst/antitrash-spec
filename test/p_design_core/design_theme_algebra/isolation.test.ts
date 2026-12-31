import { expect, test } from "bun:test";
import { readdirSync, readFileSync } from "node:fs";
import { dirname, join, relative, resolve, sep } from "node:path";

// Reads only the owning plane's sources.
const implRoot = resolve(import.meta.dir, "../../../impl");
const planeRoot = join(implRoot, "p_design_core");
const ALLOWED_PLANES = [
  "p_design_core",
  "p_ssot",
  "connectors/p_conn_design_core_spec_core",
];
const ALLOWED_EXTERNAL = [
  "node:crypto",
  "node:fs",
  "node:os",
  "node:path",
  "node:url",
  "@material/material-color-utilities",
  "culori",
  "style-dictionary",
];

const sources = (readdirSync(planeRoot, { recursive: true }) as string[])
  .filter((f) => f.endsWith(".ts"))
  .map((f) => ({ file: join(planeRoot, f), text: readFileSync(join(planeRoot, f), "utf8") }));
const scanner = new Bun.Transpiler({ loader: "ts" });
const imports = sources.flatMap(({ file, text }) => {
  const specs = new Set([
    ...scanner.scanImports(text).map((i) => i.path),
    ...[...text.matchAll(/^(?:import|export)\b[^;]*?\bfrom\s+"([^"]+)"/gm)].map((m) => m[1]!),
  ]);
  return [...specs].map((spec) => ({ file, spec }));
});

test("imports stay inside @P_design_core or its declared boundaries", () => {
  expect(sources.length).toBeGreaterThan(0);
  const bad = imports.filter(({ file, spec }) => {
    if (!spec.startsWith(".")) return !ALLOWED_EXTERNAL.some((e) => spec === e || spec.startsWith(`${e}/`));
    const rel = relative(implRoot, resolve(dirname(file), spec)).split(sep).join("/");
    return !ALLOWED_PLANES.some((p) => rel.startsWith(`${p}/`));
  });
  expect(bad).toEqual([]);
});

test("sources never write to stdout", () => {
  expect(sources.filter((s) => /console\.(log|info|debug)\s*\(|process\.stdout\.write/.test(s.text)).map((s) => s.file)).toEqual([]);
});
