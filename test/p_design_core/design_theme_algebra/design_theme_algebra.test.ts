import { expect, test } from "bun:test";
import {
  DesignThemeError,
  generateThemePair,
} from "../../../impl/p_design_core/design_theme_algebra/design_theme_algebra";

test("deterministically derives WCAG AA light and dark themes even from extreme seeds", () => {
  const extremeSeeds = ["#1d4ed8", "#ffff00", "#000000", "#ffffff", "#00ff88", "#ff00ff"];
  for (const seed of extremeSeeds) {
    const pair = generateThemePair(seed, "brand_x", "Brand X");
    expect(pair.light.contrast_audit.passed).toBe(true);
    expect(pair.light.contrast_audit.min_text_ratio).toBeGreaterThanOrEqual(4.5);
    expect(pair.light.contrast_audit.min_ui_ratio).toBeGreaterThanOrEqual(3.0);
    expect(pair.dark.contrast_audit.passed).toBe(true);
    expect(pair.dark.contrast_audit.min_text_ratio).toBeGreaterThanOrEqual(4.5);
    expect(pair.dark.contrast_audit.min_ui_ratio).toBeGreaterThanOrEqual(3.0);
  }
});

test("deterministic output for identical seed and rejects malformed hex", () => {
  const a = generateThemePair("#2563eb", "acme", "Acme");
  const b = generateThemePair("#2563eb", "acme", "Acme");
  expect(a).toEqual(b);
  expect(() => generateThemePair("not-a-hex", "acme", "Acme")).toThrow(DesignThemeError);
});
