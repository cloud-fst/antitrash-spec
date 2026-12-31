import { expect, test } from "bun:test";
import { mkdtempSync, rmSync } from "node:fs";
import { tmpdir } from "node:os";
import { join } from "node:path";
import { forwardReadKit, forwardReadTheme } from "../../../../impl/connectors/p_conn_handoff_gate_design_core/handoff_design_forward/handoff_design_forward";

test("forwards missing theme and kit reads to @P_design_core", () => {
  const dir = mkdtempSync(join(tmpdir(), "conn-hd-"));
  try {
    const t = forwardReadTheme(dir, "missing");
    expect(t.ok).toBe(false);
    const k = forwardReadKit(dir, "kit_v1");
    expect(k.ok).toBe(false);
    if (!k.ok) expect(k.error.code).toBe("KIT_NOT_FOUND");
  } finally {
    rmSync(dir, { recursive: true, force: true });
  }
});
