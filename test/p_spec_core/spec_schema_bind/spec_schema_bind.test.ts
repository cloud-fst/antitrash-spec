import { expect, test } from "bun:test";
import type { ValidateSpec } from "../../../impl/p_spec_core/spec_schema_bind/spec_schema_bind";
import { validateSpec } from "../../../impl/p_spec_core/spec_plane_compose/spec_plane_compose";

// DUMMY: spec_schema_bind declares types only; executable body count is 0.
export const DUMMY = true;

test("ValidateSpec takes a spec and domain packs", () => {
  const bound: ValidateSpec = validateSpec;
  expect(bound.length).toBe(2);
});
