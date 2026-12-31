import { readFileSync } from "node:fs";
import { resolve } from "node:path";
import StyleDictionary from "style-dictionary";

interface WorkerInput {
  readonly build_dir: string;
  readonly light_tokens: Record<string, unknown>;
  readonly dark_tokens: Record<string, unknown>;
  readonly layout_tokens?: Record<string, unknown>;
}

export async function runCssWorker(inputPath: string): Promise<void> {
  const raw = readFileSync(inputPath, "utf8");
  const input = JSON.parse(raw) as WorkerInput;
  const buildPath = `${resolve(input.build_dir)}/`;

  const lightSd = new StyleDictionary({
    log: { verbosity: "silent" },
    tokens: input.light_tokens as never,
    platforms: {
      css: {
        transformGroup: "css",
        buildPath,
        files: [
          {
            destination: "tokens.light.css",
            format: "css/variables",
            options: { selector: ":root" },
          },
        ],
      },
    },
  });
  await lightSd.buildAllPlatforms();

  const darkSd = new StyleDictionary({
    log: { verbosity: "silent" },
    tokens: input.dark_tokens as never,
    platforms: {
      css: {
        transformGroup: "css",
        buildPath,
        files: [
          {
            destination: "tokens.dark.css",
            format: "css/variables",
            options: { selector: '[data-theme="dark"]' },
          },
        ],
      },
    },
  });
  await darkSd.buildAllPlatforms();

  if (input.layout_tokens) {
    const layoutSd = new StyleDictionary({
      log: { verbosity: "silent" },
      tokens: input.layout_tokens as never,
      platforms: {
        css: {
          transformGroup: "css",
          buildPath,
          files: [
            {
              destination: "tokens.layout.css",
              format: "css/variables",
              options: { selector: ":root" },
            },
          ],
        },
      },
    });
    await layoutSd.buildAllPlatforms();
  }
}

if (import.meta.main) {
  const argPath = process.argv[2];
  if (!argPath) {
    process.stderr.write("Missing worker input JSON path.\n");
    process.exit(2);
  }
  runCssWorker(argPath).catch((err: unknown) => {
    const msg = err instanceof Error ? err.message : String(err);
    process.stderr.write(`${msg}\n`);
    process.exit(1);
  });
}
