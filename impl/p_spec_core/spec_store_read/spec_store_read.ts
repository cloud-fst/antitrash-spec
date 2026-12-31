/** Read side of the Living Spec store. */

import { existsSync, readdirSync, readFileSync } from "node:fs";
import { join } from "node:path";
import type { JsonValue, LivingSpec } from "../../p_ssot/ssot_axiom_schema/ssot_axiom_schema";
import type { CandidateRecord, StoredSpec } from "../../p_ssot/ssot_mcp_contract/ssot_mcp_contract";
import type { StoredLivingSpec } from "../spec_schema_bind/spec_schema_bind";
import fixture from "./admin_shell_d12.spec.json";

const BUILTIN = fixture as unknown as StoredLivingSpec;
const PAGE_ID = /^[a-z0-9][a-z0-9_-]{0,63}$/;

export class SpecStoreError extends Error {
  constructor(
    readonly code: string,
    message: string,
  ) {
    super(message);
    this.name = "SpecStoreError";
  }
}

export function storePaths(storeDir: string, pageId: string) {
  if (!PAGE_ID.test(pageId)) throw new SpecStoreError("INVALID_PAGE_ID", `Invalid page_id ${JSON.stringify(pageId)}.`);
  const dir = join(storeDir, pageId);
  return {
    committed: join(storeDir, `${pageId}.spec.json`),
    dir,
    candidate: join(dir, "candidate.json"),
    diff: join(dir, "spec_diff.json"),
    audit: join(dir, "audit.json"),
    version: (n: number) => join(dir, `v${n}`),
  };
}

function readJson(path: string): JsonValue | undefined {
  if (!existsSync(path)) return undefined;
  try {
    return JSON.parse(readFileSync(path, "utf8")) as JsonValue;
  } catch (err) {
    throw new SpecStoreError("STORE_CORRUPT", `Cannot read ${path}: ${(err as Error).message}`);
  }
}

export function readCommitted(storeDir: string, pageId: string): StoredSpec | null {
  const p = storePaths(storeDir, pageId);
  const spec = readJson(p.committed);
  if (spec !== undefined) {
    const versions = existsSync(p.dir) ? readdirSync(p.dir).flatMap((n) => (/^v\d+$/.test(n) ? [Number(n.slice(1))] : [])) : [];
    if (versions.length === 0) throw new SpecStoreError("STORE_CORRUPT", `${pageId} has a committed spec without history.`);
    return { page_id: pageId, version: Math.max(...versions), origin: "committed", spec: spec as unknown as LivingSpec };
  }
  if (pageId === BUILTIN.spatial.page_id) return { page_id: pageId, version: 0, origin: "builtin_fixture", spec: BUILTIN };
  return null;
}

export function readCandidate(storeDir: string, pageId: string): CandidateRecord | null {
  const value = readJson(storePaths(storeDir, pageId).candidate);
  return value === undefined ? null : (value as unknown as CandidateRecord);
}

export function listPages(storeDir: string): readonly string[] {
  const names = existsSync(storeDir) ? readdirSync(storeDir) : [];
  const ids = names.flatMap((n) => (n.endsWith(".spec.json") ? [n.slice(0, -".spec.json".length)] : []));
  return [...new Set([BUILTIN.spatial.page_id, ...ids.filter((x) => PAGE_ID.test(x))])].sort();
}
