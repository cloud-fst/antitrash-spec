/** Write side of the Living Spec store. */

import { existsSync, mkdirSync, renameSync, rmSync, writeFileSync } from "node:fs";
import { join } from "node:path";
import type { CandidateRecord, HandoffDiff } from "../../p_ssot/ssot_mcp_contract/ssot_mcp_contract";
import type { StoredLivingSpec } from "../spec_schema_bind/spec_schema_bind";
import { SpecStoreError, storePaths } from "../spec_store_read/spec_store_read";

const encode = (value: unknown): string => `${JSON.stringify(value, null, 2)}\n`;

function writeAtomic(path: string, value: unknown): void {
  const tmp = `${path}.tmp`;
  writeFileSync(tmp, encode(value));
  renameSync(tmp, path);
}

export function writeCandidate(storeDir: string, candidate: CandidateRecord): void {
  const p = storePaths(storeDir, candidate.page_id);
  mkdirSync(p.dir, { recursive: true });
  writeAtomic(p.diff, candidate.diff);
  writeAtomic(p.audit, candidate.audit);
  writeAtomic(p.candidate, candidate);
}

/** Writes an immutable version directory, then advances the committed pointer. */
export function writeVersion(storeDir: string, spec: StoredLivingSpec, handoff: HandoffDiff): string {
  const p = storePaths(storeDir, handoff.page_id);
  const dir = p.version(handoff.to_version);
  if (existsSync(dir)) throw new SpecStoreError("VERSION_EXISTS", `Version ${handoff.to_version} of ${handoff.page_id} already exists.`);
  const staging = `${dir}.staging`;
  rmSync(staging, { recursive: true, force: true });
  mkdirSync(staging, { recursive: true });
  writeFileSync(join(staging, "spec.json"), encode(spec), { flag: "wx", mode: 0o444 });
  writeFileSync(join(staging, "handoff_diff.json"), encode(handoff), { flag: "wx", mode: 0o444 });
  renameSync(staging, dir);
  writeAtomic(p.committed, spec);
  rmSync(p.candidate, { force: true });
  return join(dir, "handoff_diff.json");
}
