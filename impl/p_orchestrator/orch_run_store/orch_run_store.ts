import { randomBytes } from "node:crypto";
import { existsSync, mkdirSync, readFileSync, renameSync, writeFileSync } from "node:fs";
import { join } from "node:path";
import type { RunStateRecord } from "../../p_ssot/ssot_run_state/ssot_run_state";
import type { RunStore } from "../orch_run_port/orch_run_port";

const SAFE_RUN_ID_RE = /^[a-z0-9][a-z0-9_-]{0,63}$/;

export class RunStoreError extends Error {
  constructor(
    readonly code: string,
    message: string,
  ) {
    super(message);
    this.name = "RunStoreError";
  }
}

export function assertSafeRunId(runId: string): string {
  if (!SAFE_RUN_ID_RE.test(runId) || runId.includes("..")) {
    throw new RunStoreError("INVALID_RUN_ID", `run_id must match ${SAFE_RUN_ID_RE.source}: got "${runId}".`);
  }
  return runId;
}

export function mintRunId(): string {
  const ts = Date.now().toString(36);
  const rnd = randomBytes(4).toString("hex");
  return `run_${ts}_${rnd}`;
}

function statePath(runsDir: string, runId: string): string {
  const safeId = assertSafeRunId(runId);
  return join(runsDir, safeId, "state.json");
}

export function createRunStore(): RunStore {
  return {
    mintId: mintRunId,
    write(runsDir: string, record: RunStateRecord): void {
      const target = statePath(runsDir, record.run_id);
      mkdirSync(join(runsDir, assertSafeRunId(record.run_id)), { recursive: true });
      const tmp = `${target}.${process.pid}.${Date.now()}.${randomBytes(4).toString("hex")}.tmp`;
      writeFileSync(tmp, `${JSON.stringify(record, null, 2)}\n`, "utf8");
      renameSync(tmp, target);
    },
    read(runsDir: string, runId: string): RunStateRecord | null {
      const target = statePath(runsDir, runId);
      if (!existsSync(target)) return null;
      try {
        const raw = readFileSync(target, "utf8");
        const parsed = JSON.parse(raw) as RunStateRecord;
        if (!parsed || typeof parsed.run_id !== "string" || typeof parsed.status !== "string") {
          throw new RunStoreError("RUN_STATE_CORRUPT", `Corrupt run state for ${runId}.`);
        }
        return parsed;
      } catch (err) {
        if (err instanceof RunStoreError) throw err;
        throw new RunStoreError("RUN_STATE_CORRUPT", `Failed to parse run state for ${runId}.`);
      }
    },
  };
}
