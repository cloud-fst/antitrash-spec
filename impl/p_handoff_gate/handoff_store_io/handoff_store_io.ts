import { existsSync, mkdirSync, readFileSync, renameSync, writeFileSync } from "node:fs";
import { join } from "node:path";
import type {
  FrontendHandoffBundle,
  JoinVerifyRecord,
} from "../../p_ssot/ssot_handoff_contract/ssot_handoff_contract";
import type { HandoffStore } from "../handoff_gate_port/handoff_gate_port";

const SAFE_HANDOFF_ID_RE = /^[a-z0-9][a-z0-9._-]{0,63}$/;

export class HandoffStoreError extends Error {
  constructor(
    readonly code: string,
    message: string,
  ) {
    super(message);
    this.name = "HandoffStoreError";
  }
}

export function assertSafeHandoffId(id: string, field: string): string {
  if (
    typeof id !== "string" ||
    !SAFE_HANDOFF_ID_RE.test(id) ||
    id.includes("..") ||
    id.includes("/") ||
    id.includes("\\")
  ) {
    throw new HandoffStoreError(
      "INVALID_ARTIFACT_ID",
      `Invalid ${field} "${String(id)}": must match ${SAFE_HANDOFF_ID_RE.source} with no traversal segments.`,
    );
  }
  return id;
}

function atomicWriteJson(targetPath: string, payload: unknown): void {
  const tmpPath = `${targetPath}.${process.pid}.${Date.now()}.tmp`;
  writeFileSync(tmpPath, `${JSON.stringify(payload, null, 2)}\n`, "utf8");
  renameSync(tmpPath, targetPath);
}

export function createHandoffStore(): HandoffStore {
  return {
    writeJoinRecord(handoffDir: string, record: JoinVerifyRecord): void {
      const safePage = assertSafeHandoffId(record.page_id, "page_id");
      const safeJoin = assertSafeHandoffId(record.join_id, "join_id");
      const dir = join(handoffDir, "joins", safePage);
      mkdirSync(dir, { recursive: true });
      atomicWriteJson(join(dir, `${safeJoin}.json`), record);
    },

    readJoinRecord(handoffDir: string, pageId: string, joinId: string): JoinVerifyRecord | null {
      const safePage = assertSafeHandoffId(pageId, "page_id");
      const safeJoin = assertSafeHandoffId(joinId, "join_id");
      const target = join(handoffDir, "joins", safePage, `${safeJoin}.json`);
      if (!existsSync(target)) return null;
      try {
        return JSON.parse(readFileSync(target, "utf8")) as JoinVerifyRecord;
      } catch {
        throw new HandoffStoreError("ARTIFACT_CORRUPT", `Failed to parse join record at ${target}.`);
      }
    },

    readBundle(handoffDir: string, pageId: string, version: string): FrontendHandoffBundle | null {
      const safePage = assertSafeHandoffId(pageId, "page_id");
      const safeVer = assertSafeHandoffId(version, "version");
      const target = join(handoffDir, "bundles", safePage, `${safeVer}.json`);
      if (!existsSync(target)) return null;
      try {
        return JSON.parse(readFileSync(target, "utf8")) as FrontendHandoffBundle;
      } catch {
        throw new HandoffStoreError("ARTIFACT_CORRUPT", `Failed to parse handoff bundle at ${target}.`);
      }
    },
  };
}
