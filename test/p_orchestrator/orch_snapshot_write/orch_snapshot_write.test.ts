import { expect, test } from "bun:test";
import { existsSync, mkdtempSync, readFileSync, rmSync } from "node:fs";
import { tmpdir } from "node:os";
import { join } from "node:path";
import {
  SnapshotWriteError,
  writeRoundSnapshot,
} from "../../../impl/p_orchestrator/orch_snapshot_write/orch_snapshot_write";

test("atomically writes round_n.json and updates manifest.json", () => {
  const dir = mkdtempSync(join(tmpdir(), "snap-"));
  try {
    writeRoundSnapshot(dir, {
      run_id: "run_test_1",
      page_id: "demo_page",
      round: 1,
      timestamp: "2026-12-30T00:00:00.000Z",
      spec: { spatial: { page_id: "demo_page" } },
      violations: [],
      gaps: [],
      audit: { round: 1, calls: [], gaps: [], violations: [], converged: false },
    });
    writeRoundSnapshot(dir, {
      run_id: "run_test_1",
      page_id: "demo_page",
      round: 2,
      timestamp: "2026-12-30T00:01:00.000Z",
      spec: { spatial: { page_id: "demo_page" } },
      violations: [],
      gaps: [],
      audit: { round: 2, calls: [], gaps: [], violations: [], converged: true },
    });

    expect(existsSync(join(dir, "demo_page", "round_1.json"))).toBe(true);
    expect(existsSync(join(dir, "demo_page", "round_2.json"))).toBe(true);
    const manifest = JSON.parse(readFileSync(join(dir, "demo_page", "manifest.json"), "utf8"));
    expect(manifest.page_id).toBe("demo_page");
    expect(manifest.rounds).toHaveLength(2);
    expect(manifest.rounds[1].converged).toBe(true);
    writeRoundSnapshot(dir, {
      run_id: "run_test_2",
      page_id: "demo_page",
      round: 1,
      timestamp: "2026-12-30T00:02:00.000Z",
      spec: { spatial: { page_id: "demo_page" } },
      violations: [],
      gaps: [],
      audit: { round: 1, calls: [], gaps: [], violations: [], converged: false },
      driver_source: "cursor_external",
    });
    const reset = JSON.parse(readFileSync(join(dir, "demo_page", "manifest.json"), "utf8"));
    expect(reset.rounds).toHaveLength(1);
    expect(reset.rounds[0].run_id).toBe("run_test_2");
    expect(reset.latest_round).toBe(1);
    expect(reset.driver_source).toBe("cursor_external");
  } finally {
    rmSync(dir, { recursive: true, force: true });
  }
});

test("rejects a dotted page_id", () => {
  const dir = mkdtempSync(join(tmpdir(), "snap-dot-"));
  try {
    expect(() =>
      writeRoundSnapshot(dir, {
        run_id: "run_1",
        page_id: "demo.page",
        round: 1,
        timestamp: "2026-12-30T00:00:00.000Z",
        spec: {},
        violations: [],
        gaps: [],
        audit: { round: 1, calls: [], gaps: [], violations: [], converged: false },
      }),
    ).toThrow(SnapshotWriteError);
  } finally {
    rmSync(dir, { recursive: true, force: true });
  }
});

test("rejects traversal page_id", () => {
  const dir = mkdtempSync(join(tmpdir(), "snap-bad-"));
  try {
    expect(() =>
      writeRoundSnapshot(dir, {
        run_id: "run_1",
        page_id: "../escape",
        round: 1,
        timestamp: "2026-12-30T00:00:00.000Z",
        spec: {},
        violations: [],
        gaps: [],
        audit: { round: 1, calls: [], gaps: [], violations: [], converged: false },
      }),
    ).toThrow(SnapshotWriteError);
  } finally {
    rmSync(dir, { recursive: true, force: true });
  }
});
