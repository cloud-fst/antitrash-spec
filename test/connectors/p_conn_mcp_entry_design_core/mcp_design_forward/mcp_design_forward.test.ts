import { expect, test } from "bun:test";
import { mkdtempSync, rmSync } from "node:fs";
import { tmpdir } from "node:os";
import { join } from "node:path";
import {
  forwardGenerateTheme,
  forwardReadTheme,
} from "../../../../impl/connectors/p_conn_mcp_entry_design_core/mcp_design_forward/mcp_design_forward";

test("forwards theme generation and read to @P_design_core", () => {
  const dir = mkdtempSync(join(tmpdir(), "conn-md-"));
  try {
    const gen = forwardGenerateTheme({ design_dir: dir, seed_hex: "#2563eb", theme_id: "brand_a" });
    expect(gen.ok).toBe(true);
    const read = forwardReadTheme(dir, "brand_a");
    expect(read.ok).toBe(true);
  } finally {
    rmSync(dir, { recursive: true, force: true });
  }
});
