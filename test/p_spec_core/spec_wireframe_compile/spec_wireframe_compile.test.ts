import { expect, test } from "bun:test";
import { computeDiff } from "../../../impl/p_spec_core/spec_diff_compute/spec_diff_compute";
import { readCommitted } from "../../../impl/p_spec_core/spec_store_read/spec_store_read";
import { compileWireframe } from "../../../impl/p_spec_core/spec_wireframe_compile/spec_wireframe_compile";

const load = (): any => structuredClone(readCommitted("/nonexistent-store", "admin_shell_d12")!.spec);

test("is deterministic and renders five states", () => {
  const html = compileWireframe(load(), null);
  expect(html).toBe(compileWireframe(load(), null));
  for (const s of ["loading", "empty", "ready", "error_denied", "error_unavailable"]) expect(html).toContain(`data-switch="${s}"`);
  expect(html).toContain("hasDirtyDraft == true");
  expect(html).toContain("data-retry-disabled");
});

test("escapes untrusted labels", () => {
  const s = load();
  s.spatial.title = "</script><img src=x onerror=alert(1)>";
  const html = compileWireframe(s, null);
  expect(html).not.toContain("<img");
  expect(html.match(/<\/script>/g)).toHaveLength(2);
});

test("marks diff targets", () => {
  const s = load();
  s.spatial.zones[0].elements[0].label = "Other";
  s.spatial.zones[0].elements.push({ element_id: "fresh", kind: "badge", label: "Fresh" });
  s.discrete_states.zones[0].states.ready.visible_elements.push("fresh");
  const html = compileWireframe(s, computeDiff(load(), s));
  expect(html).toContain('data-diff="added"');
  expect(html).toContain('data-diff="changed"');
});
