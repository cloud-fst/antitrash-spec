import { expect, test } from "bun:test";
import { computeDiff, computeStructuralDiff } from "../../../impl/p_spec_core/spec_diff_compute/spec_diff_compute";
import { readCommitted } from "../../../impl/p_spec_core/spec_store_read/spec_store_read";

const load = (): any => structuredClone(readCommitted("/nonexistent-store", "admin_shell_d12")!.spec);

test("identical specs produce an empty diff", () => {
  expect(computeDiff(load(), load()).entries).toEqual([]);
});

test("classifies added, changed, and removed elements by id", () => {
  const next = load();
  const els = next.spatial.zones[0].elements;
  els.unshift({ element_id: "fresh", kind: "badge", label: "Fresh" });
  els[1].label = "Expand rail";
  next.dictionary.fields[1].fallback_display = "n/a";
  next.spatial.zones[2].elements.shift();
  const d = computeDiff(load(), next);
  expect(d.added_ids).toEqual(["element:top_bar/fresh"]);
  expect(d.changed_ids).toEqual(["element:top_bar/collapse", "element:top_bar/store_selector"]);
  expect(d.removed_ids).toEqual(["element:page_toolbar/title"]);
  expect(d.entries).toContainEqual({ op: "change", json_path: "$.spatial.zones[zone_id=top_bar].elements[element_id=collapse].label", before: "Collapse rail", after: "Expand rail" });
});

test("a missing base marks everything added", () => {
  expect(computeDiff(null, load()).entries[0]?.op).toBe("add");
});

test("tolerant structural diff accepts partial JSON", () => {
  const d = computeStructuralDiff("page_a", { spatial: { page_id: "page_a" } }, { spatial: null });
  expect(d.page_id).toBe("page_a");
  expect(d.entries.length).toBeGreaterThan(0);
  expect(computeStructuralDiff("page_a", null, { ok: true }).entries[0]?.op).toBe("add");
});
