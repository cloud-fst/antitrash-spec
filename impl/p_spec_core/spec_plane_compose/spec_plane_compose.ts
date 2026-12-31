/** Composition root of @P_spec_core. Register new domain packs in REGISTRY. */

import { createHash } from "node:crypto";
import type { JsonValue, LivingSpec } from "../../p_ssot/ssot_axiom_schema/ssot_axiom_schema";
import type {
  AxiomCatalog,
  CandidateInput,
  CandidateRecord,
  CommitCall,
  CommitResult,
  DiffCall,
  Failure,
  HandoffDiff,
  ListResult,
  PageRef,
  ReadResult,
  RenderCall,
  RenderResult,
  SaveResult,
  SpecDiff,
} from "../../p_ssot/ssot_mcp_contract/ssot_mcp_contract";
import type { ValidationResult, Violation } from "../../p_ssot/ssot_rule_catalog/ssot_rule_catalog";
import { describeAxioms, parseSpec, runJudge } from "../spec_axiom_validate/spec_axiom_validate";
import { computeDiff, computeStructuralDiff } from "../spec_diff_compute/spec_diff_compute";
import { IAM_AUTHZ_PACK } from "../spec_pack_iam/spec_pack_iam";
import type { DomainPackRegistry } from "../spec_pack_port/spec_pack_port";
import type { ValidateSpec } from "../spec_schema_bind/spec_schema_bind";
import { listPages, readCandidate, readCommitted, SpecStoreError } from "../spec_store_read/spec_store_read";
import { writeCandidate, writeVersion } from "../spec_store_write/spec_store_write";
import { compileWireframe } from "../spec_wireframe_compile/spec_wireframe_compile";

const REGISTRY: DomainPackRegistry = Object.freeze({ [IAM_AUTHZ_PACK.pack_id]: IAM_AUTHZ_PACK });

const asJson = (spec: LivingSpec): JsonValue => spec as unknown as JsonValue;
const fail = (code: string, message: string, violations: readonly Violation[] = []): Failure => ({ ok: false, code, message, violations });

function guarded<T>(run: () => T | Failure): T | Failure {
  try {
    return run();
  } catch (err) {
    if (err instanceof SpecStoreError) return fail(err.code, err.message);
    throw err;
  }
}

export const validateSpec: ValidateSpec = (spec, domainPacks): ValidationResult => runJudge(spec, domainPacks, REGISTRY);

export function getAxiomCatalog(): AxiomCatalog {
  return describeAxioms(REGISTRY);
}

export function getPage(ref: PageRef): ReadResult {
  return guarded<ReadResult>(() => {
    const stored = readCommitted(ref.store_dir, ref.page_id);
    return stored ? { ok: true, stored } : fail("PAGE_NOT_FOUND", `No committed spec for ${ref.page_id}.`);
  });
}

export function getPageList(storeDir: string): ListResult {
  return { page_ids: listPages(storeDir) };
}

export function diffSpecs(call: DiffCall): SpecDiff {
  return computeStructuralDiff(call.page_id, call.before, call.after);
}

export function saveCandidate(input: CandidateInput): SaveResult {
  return guarded<SaveResult>(() => {
    const verdict = validateSpec(input.spec, input.domain_packs);
    if (verdict.status === "FAIL") return fail("SPEC_INVALID", "Candidate failed validation.", verdict.violations);
    const spec = input.spec as unknown as LivingSpec;
    if (spec.spatial.page_id !== input.page_id) return fail("PAGE_MISMATCH", `Spec page_id ${spec.spatial.page_id} != ${input.page_id}.`);
    const base = readCommitted(input.store_dir, input.page_id);
    const current = base?.version ?? 0;
    if (current !== input.base_version) return fail("STALE_BASE", `Base version ${input.base_version} is stale; current is ${current}.`);
    const body = {
      page_id: input.page_id,
      base_version: input.base_version,
      spec,
      diff: computeDiff(base?.spec ?? null, spec),
      domain_packs: input.domain_packs,
      e2e_scenarios: input.e2e_scenarios,
      audit: input.audit,
    };
    const candidate: CandidateRecord = { candidate_id: createHash("sha256").update(JSON.stringify(body)).digest("hex").slice(0, 16), ...body };
    writeCandidate(input.store_dir, candidate);
    return { ok: true, candidate };
  });
}

export function renderWireframe(call: RenderCall): RenderResult {
  return guarded<RenderResult>(() => {
    const base = readCommitted(call.store_dir, call.page_id);
    if (call.spec !== null) {
      const parsed = parseSpec(call.spec, REGISTRY);
      if (!parsed.ok) return fail("SPEC_INVALID", "Spec does not match the schema.", parsed.result.violations);
      if (parsed.spec.spatial.page_id !== call.page_id) return fail("PAGE_MISMATCH", `Spec page_id != ${call.page_id}.`);
      const html = compileWireframe(parsed.spec, base ? computeDiff(base.spec, parsed.spec) : null);
      return { ok: true, page_id: call.page_id, source: "inline", candidate_id: null, html };
    }
    const candidate = call.view === "committed" ? null : readCandidate(call.store_dir, call.page_id);
    if (candidate) {
      const html = compileWireframe(candidate.spec, base ? candidate.diff : null);
      return { ok: true, page_id: call.page_id, source: "candidate", candidate_id: candidate.candidate_id, html };
    }
    if (call.view === "candidate") return fail("CANDIDATE_NOT_FOUND", `No candidate for ${call.page_id}.`);
    if (!base) return fail("PAGE_NOT_FOUND", `No spec for ${call.page_id}.`);
    return { ok: true, page_id: call.page_id, source: base.origin, candidate_id: null, html: compileWireframe(base.spec, null) };
  });
}

export function commitVersion(call: CommitCall): CommitResult {
  return guarded<CommitResult>(() => {
    const candidate = readCandidate(call.store_dir, call.page_id);
    if (!candidate) return fail("CANDIDATE_NOT_FOUND", `No candidate for ${call.page_id}.`);
    if (candidate.candidate_id !== call.candidate_id) {
      return fail("CANDIDATE_MISMATCH", `Current candidate is ${candidate.candidate_id}.`);
    }
    const current = readCommitted(call.store_dir, call.page_id)?.version ?? 0;
    if (current !== candidate.base_version) return fail("STALE_BASE", `Candidate is based on v${candidate.base_version}; current is v${current}.`);
    const verdict = validateSpec(asJson(candidate.spec), candidate.domain_packs);
    if (verdict.status === "FAIL") return fail("SPEC_INVALID", "Candidate failed validation.", verdict.violations);
    const handoff: HandoffDiff = {
      page_id: call.page_id,
      from_version: current,
      to_version: current + 1,
      candidate_id: candidate.candidate_id,
      reviewer: call.reviewer,
      diff: candidate.diff,
      e2e_scenarios: candidate.e2e_scenarios,
    };
    const handoff_path = writeVersion(call.store_dir, candidate.spec, handoff);
    return { ok: true, version: handoff.to_version, handoff_path, handoff };
  });
}
