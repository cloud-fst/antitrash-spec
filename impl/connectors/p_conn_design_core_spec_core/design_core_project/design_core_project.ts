import type { PageRef } from "../../../p_ssot/ssot_mcp_contract/ssot_mcp_contract";

export function projectSpecRead(ref: PageRef): PageRef {
  return {
    store_dir: ref.store_dir,
    page_id: ref.page_id,
  };
}
