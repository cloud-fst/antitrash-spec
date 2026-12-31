import { expect, test } from "bun:test";
import {
  projectHandoffRead,
  projectJoinVerify,
} from "../../../../impl/connectors/p_conn_mcp_entry_handoff_gate/mcp_handoff_project/mcp_handoff_project";

test("purely projects handoff gate calls", () => {
  expect(projectJoinVerify({ specs_dir: "/s", design_dir: "/d", handoff_dir: "/h", page_id: "p1", theme_id: "t1" }).page_id).toBe("p1");
  expect(projectHandoffRead({ handoff_dir: "/h", page_id: "p1", version: "1" }).version).toBe("1");
});
