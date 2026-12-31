/** Pure forwarding for @P_conn_orchestrator_spec_core. */

import { diffSpecs, getAxiomCatalog, getPage, saveCandidate, validateSpec } from "../../../p_spec_core/spec_plane_compose/spec_plane_compose";
import type { DiffSpecsCall, DiffSpecsReply, GetAxiomCatalogReply, GetPageCall, GetPageReply, SaveCandidateCall, SaveCandidateReply, ValidateSpecCall, ValidateSpecReply } from "../orch_core_project/orch_core_project";

export function forwardValidateSpec(call: ValidateSpecCall): ValidateSpecReply {
  return validateSpec(call.spec, call.domain_packs);
}

export function forwardGetAxiomCatalog(): GetAxiomCatalogReply {
  return getAxiomCatalog();
}

export function forwardGetPage(call: GetPageCall): GetPageReply {
  return getPage(call);
}

export function forwardSaveCandidate(call: SaveCandidateCall): SaveCandidateReply {
  return saveCandidate(call);
}

export function forwardDiffSpecs(call: DiffSpecsCall): DiffSpecsReply {
  return diffSpecs(call);
}
