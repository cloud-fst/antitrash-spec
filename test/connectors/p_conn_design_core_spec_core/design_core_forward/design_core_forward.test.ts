import { expect, test } from "bun:test";
import { forwardReadSpec } from "../../../../impl/connectors/p_conn_design_core_spec_core/design_core_forward/design_core_forward";

test("forwards committed LivingSpec read to @P_spec_core", () => {
  const res = forwardReadSpec({ store_dir: "/nonexistent", page_id: "admin_shell_d12" });
  expect(res.ok).toBe(true);
});
