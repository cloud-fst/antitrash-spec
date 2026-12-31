import { randomBytes } from "node:crypto";
import { mkdirSync, readFileSync, renameSync, writeFileSync } from "node:fs";
import { join } from "node:path";
import { SAFE_ID_PATTERN, type RoundManifest, type RoundManifestEntry, type RoundSnapshot } from "../../p_ssot/ssot_run_state/ssot_run_state";
import type { WriteRoundSnapshot } from "../orch_run_port/orch_run_port";

const SAFE_PAGE_ID_RE = new RegExp(SAFE_ID_PATTERN);

export class SnapshotWriteError extends Error {
  constructor(
    readonly code: string,
    message: string,
  ) {
    super(message);
    this.name = "SnapshotWriteError";
  }
}

function assertSafePageId(pageId: string): string {
  if (!SAFE_PAGE_ID_RE.test(pageId) || pageId.includes("..")) {
    throw new SnapshotWriteError("INVALID_PAGE_ID", `Invalid page_id for preview snapshot: ${pageId}`);
  }
  return pageId;
}

function atomicWriteJson(filePath: string, payload: unknown): void {
  const tmpPath = `${filePath}.${process.pid}.${Date.now()}.${randomBytes(4).toString("hex")}.tmp`;
  writeFileSync(tmpPath, `${JSON.stringify(payload, null, 2)}\n`, "utf8");
  renameSync(tmpPath, filePath);
}

function readManifest(manifestPath: string, pageId: string): RoundManifest {
  try {
    const raw = readFileSync(manifestPath, "utf8");
    const parsed = JSON.parse(raw) as RoundManifest;
    if (parsed && Array.isArray(parsed.rounds)) {
      return parsed;
    }
  } catch {
    // Missing or unreadable manifest starts fresh.
  }
  return {
    page_id: pageId,
    updated_at: new Date().toISOString(),
    rounds: [],
  };
}

export const writeRoundSnapshot: WriteRoundSnapshot = (previewDir: string, snapshot: RoundSnapshot): void => {
  const safePageId = assertSafePageId(snapshot.page_id);
  if (!Number.isInteger(snapshot.round) || snapshot.round < 1) {
    throw new SnapshotWriteError("INVALID_ROUND", `Snapshot round must be a positive integer; got ${snapshot.round}.`);
  }
  const pageDir = join(previewDir, safePageId);
  mkdirSync(pageDir, { recursive: true });

  const fileName = `round_${snapshot.round}.json`;
  atomicWriteJson(join(pageDir, fileName), snapshot);

  const manifestPath = join(pageDir, "manifest.json");
  const prev = readManifest(manifestPath, safePageId);
  const sameRun = prev.rounds.filter((r) => r.run_id === snapshot.run_id && r.round !== snapshot.round);
  const entry: RoundManifestEntry = {
    round: snapshot.round,
    run_id: snapshot.run_id,
    file: fileName,
    timestamp: snapshot.timestamp,
    violation_count: snapshot.violations.length,
    gap_count: snapshot.gaps.length,
    converged: snapshot.audit.converged,
  };
  const nextRounds = [...sameRun, entry].sort((a, b) => a.round - b.round);
  const nextManifest: RoundManifest = {
    page_id: safePageId,
    updated_at: snapshot.timestamp,
    rounds: nextRounds,
    latest_round: snapshot.round,
    ...(snapshot.driver_source === undefined ? {} : { driver_source: snapshot.driver_source }),
  };
  atomicWriteJson(manifestPath, nextManifest);
};
