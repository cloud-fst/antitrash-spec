/** Deterministic structural diff keyed by stable identifiers. */

import type { JsonValue, LivingSpec } from "../../p_ssot/ssot_axiom_schema/ssot_axiom_schema";
import type { DiffEntry, SpecDiff } from "../../p_ssot/ssot_mcp_contract/ssot_mcp_contract";

type Obj = { readonly [key: string]: JsonValue };

const KEYS = ["element_id", "transition_id", "field_key", "zone_id", "trigger_id", "key"] as const;

const isObj = (x: JsonValue | undefined): x is Obj => typeof x === "object" && x !== null && !Array.isArray(x);
const isArr = (x: JsonValue | undefined): x is readonly JsonValue[] => Array.isArray(x);
/** Own keys only: an incomplete spec may use a name that also lives on Object.prototype. */
const own = (x: Obj, key: string): JsonValue | undefined => (Object.hasOwn(x, key) ? x[key] : undefined);

function keyOf(items: readonly JsonValue[]): string | undefined {
  if (items.length === 0 || !items.every(isObj)) return undefined;
  return KEYS.find((k) => items.every((it) => typeof own(it as Obj, k) === "string"));
}

function walk(before: JsonValue | undefined, after: JsonValue | undefined, path: string, out: DiffEntry[]): void {
  if (before === undefined && after !== undefined) {
    out.push({ op: "add", json_path: path, before: null, after });
    return;
  }
  if (after === undefined && before !== undefined) {
    out.push({ op: "remove", json_path: path, before, after: null });
    return;
  }
  if (isObj(before) && isObj(after)) {
    for (const k of [...new Set([...Object.keys(before), ...Object.keys(after)])].sort()) walk(own(before, k), own(after, k), `${path}.${k}`, out);
    return;
  }
  if (isArr(before) && isArr(after)) {
    const k = keyOf([...before, ...after]);
    if (k) {
      const index = (xs: readonly JsonValue[]) => new Map(xs.map((x) => [String((x as Obj)[k]), x]));
      const a = index(before);
      const b = index(after);
      for (const id of [...new Set([...a.keys(), ...b.keys()])]) walk(a.get(id), b.get(id), `${path}[${k}=${id}]`, out);
      return;
    }
  }
  if (JSON.stringify(before) !== JSON.stringify(after)) {
    out.push({ op: "change", json_path: path, before: before ?? null, after: after ?? null });
  }
}

function canonical(x: unknown): string {
  if (Array.isArray(x)) return `[${x.map(canonical).join(",")}]`;
  if (x !== null && typeof x === "object") {
    const o = x as Record<string, unknown>;
    return `{${Object.keys(o)
      .sort()
      .map((k) => `${JSON.stringify(k)}:${canonical(o[k])}`)
      .join(",")}}`;
  }
  return JSON.stringify(x);
}

/** Object rows at `path`; a missing or malformed branch reads as empty. */
function rowsAt(root: JsonValue | null, ...path: readonly string[]): readonly Obj[] {
  let node: JsonValue | undefined = root ?? undefined;
  for (const key of path) node = isObj(node) ? own(node, key) : undefined;
  return isArr(node) ? node.filter(isObj) : [];
}

/** Fingerprint of every highlightable zone and element, including bound fields and transitions. */
function fingerprints(spec: JsonValue | null): Map<string, string> {
  const out = new Map<string, string>();
  const fields = new Map(rowsAt(spec, "dictionary", "fields").map((f) => [f.field_key, f]));
  const states = new Map(rowsAt(spec, "discrete_states", "zones").map((zs) => [zs.zone_id, zs.states]));
  const transitions = rowsAt(spec, "transitions", "transitions");
  for (const zone of rowsAt(spec, "spatial", "zones")) {
    if (typeof zone.zone_id !== "string") continue;
    const { elements: _elements, ...head } = zone;
    out.set(`zone:${zone.zone_id}`, canonical({ head, states: states.get(zone.zone_id) ?? null }));
    for (const e of rowsAt(zone, "elements")) {
      if (typeof e.element_id !== "string") continue;
      const bound = e.field_key ? (fields.get(e.field_key) ?? null) : null;
      const flows = e.trigger_id ? transitions.filter((t) => t.trigger_id === e.trigger_id) : [];
      out.set(`element:${zone.zone_id}/${e.element_id}`, canonical({ e, bound, flows }));
    }
  }
  return out;
}

/** Diff of two JSON values that may be incomplete specs. A null `before` means there is no baseline. */
export function computeStructuralDiff(pageId: string, before: JsonValue | null, after: JsonValue): SpecDiff {
  const entries: DiffEntry[] = [];
  walk(before ?? undefined, after, "$", entries);
  const a = fingerprints(before);
  const b = fingerprints(after);
  return {
    page_id: pageId,
    entries,
    added_ids: [...b.keys()].filter((k) => !a.has(k)),
    changed_ids: [...b.keys()].filter((k) => a.has(k) && a.get(k) !== b.get(k)),
    removed_ids: [...a.keys()].filter((k) => !b.has(k)),
  };
}

export function computeDiff(before: LivingSpec | null, after: LivingSpec): SpecDiff {
  return computeStructuralDiff(after.spatial.page_id, before as unknown as JsonValue, after as unknown as JsonValue);
}
