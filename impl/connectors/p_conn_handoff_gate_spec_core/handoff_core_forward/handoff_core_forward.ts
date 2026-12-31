import { getPage } from "../../../p_spec_core/spec_plane_compose/spec_plane_compose";
import type { PageRef, ReadResult } from "../../../p_ssot/ssot_mcp_contract/ssot_mcp_contract";
import { projectSpecRead } from "../handoff_core_project/handoff_core_project";

export function forwardReadSpec(ref: PageRef): ReadResult {
  return getPage(projectSpecRead(ref));
}
