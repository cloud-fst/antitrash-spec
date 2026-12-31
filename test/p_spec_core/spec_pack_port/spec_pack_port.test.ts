import { expect, test } from "bun:test";
import type { DomainPackRegistry } from "../../../impl/p_spec_core/spec_pack_port/spec_pack_port";
import { IAM_AUTHZ_PACK } from "../../../impl/p_spec_core/spec_pack_iam/spec_pack_iam";

// DUMMY: spec_pack_port declares types only; executable body count is 0.
export const DUMMY = true;

test("registry keys match pack ids", () => {
  const registry: DomainPackRegistry = { iam_authz: IAM_AUTHZ_PACK };
  expect(registry.iam_authz?.pack_id).toBe("iam_authz");
});
