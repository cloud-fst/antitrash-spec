/** Pure forwarding for @P_conn_mcp_entry_spec_core. */

import { commitVersion, getAxiomCatalog, getPage, getPageList, renderWireframe, validateSpec } from "../../../p_spec_core/spec_plane_compose/spec_plane_compose";
import type { CommitVersionCall, CommitVersionReply, GetAxiomCatalogReply, GetPageCall, GetPageListCall, GetPageListReply, GetPageReply, RenderWireframeCall, RenderWireframeReply, ValidateSpecCall, ValidateSpecReply } from "../mcp_core_project/mcp_core_project";

export function forwardValidateSpec(call: ValidateSpecCall): ValidateSpecReply {
  return validateSpec(call.spec, call.domain_packs);
}

export function forwardGetAxiomCatalog(): GetAxiomCatalogReply {
  return getAxiomCatalog();
}

export function forwardGetPage(call: GetPageCall): GetPageReply {
  return getPage(call);
}

export function forwardGetPageList(call: GetPageListCall): GetPageListReply {
  return getPageList(call);
}

export function forwardRenderWireframe(call: RenderWireframeCall): RenderWireframeReply {
  return renderWireframe(call);
}

export function forwardCommitVersion(call: CommitVersionCall): CommitVersionReply {
  return commitVersion(call);
}
