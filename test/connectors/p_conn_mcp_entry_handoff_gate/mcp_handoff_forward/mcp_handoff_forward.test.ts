import { expect, test } from "bun:test";
import { mkdtempSync, rmSync } from "node:fs";
import { tmpdir } from "node:os";
import { join } from "node:path";
import { forwardReadHandoff } from "../../../../impl/connectors/p_conn_mcp_entry_handoff_gate/mcp_handoff_forward/mcp_handoff_forward";

test("forwards unsealed handoff read returning BUNDLE_NOT_FOUND", () => {
  const dir = mkdtempSync(join(tmpdir(), "conn-mh-"));
  try {
    const res = forwardReadHandoff({ handoff_dir: dir, page_id: "p1", version: "1" });
    expect(res.ok).toBe(false);
    if (!res.ok) expect(res.error.code).toBe("BUNDLE_NOT_FOUND");
  } finally {
    rmSync(dir, { recursive: true, force: true });
  }
});
