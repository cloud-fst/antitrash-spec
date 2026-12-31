import { expect, test } from "bun:test";
import { PLAYGROUND_CSS, PLAYGROUND_JS, renderIndexPage, renderPlaygroundPage, wrapWireframe } from "../../../impl/p_mcp_entry/mcp_playground_render/mcp_playground_render";

const BANNED = ["innerHTML", "outerHTML", "insertAdjacentHTML", "document.write", "DOMParser", "createContextualFragment", "srcdoc", "eval(", "new Function"];

test("P1 pages have no inline script or style and escape page ids", () => {
  const index = renderIndexPage({ page_ids: ["admin_shell_d12"] });
  const page = renderPlaygroundPage({ page_id: "admin_shell_d12", has_rounds: false });
  for (const html of [index, page]) {
    expect(html).not.toMatch(/<script(?![^>]*\ssrc=)/);
    expect(html).not.toContain("<style");
    expect(html).not.toMatch(/\sstyle=/);
    expect(html).not.toMatch(/\son[a-z]+=/);
  }
  expect(page).toContain('src="/assets/playground.js"');
  expect(page).toContain('href="/assets/playground.css"');
  expect(page).toContain('sandbox="allow-scripts"');
  expect(page).toContain("data-page-id=\"admin_shell_d12\"");
  expect(renderPlaygroundPage({ page_id: "<x>", has_rounds: true })).toContain("data-page-id=\"&lt;x&gt;\"");
  expect(PLAYGROUND_CSS.length).toBeGreaterThan(20);
});

test("playground script bans DOM sinks and keeps XSS payloads as text", async () => {
  for (const token of BANNED) expect(PLAYGROUND_JS).not.toContain(token);
  expect(PLAYGROUND_JS).not.toMatch(/setTimeout\(\s*["'`]/);
  expect(PLAYGROUND_JS).not.toMatch(/setInterval\(\s*["'`]/);
  expect(() => new Function(PLAYGROUND_JS)).not.toThrow();

  const payload = "<script>alert(1)</script>";
  const img = "<img src=x onerror=alert(1)>";
  type Node = {
    tag: string;
    children: Node[];
    attrs: Record<string, string>;
    textContent: string;
    className: string;
    hidden: boolean;
    disabled: boolean;
    checked: boolean;
    value: string;
    firstChild: Node | null;
    appendChild: (n: Node) => Node;
    removeChild: (n: Node) => Node;
    setAttribute: (k: string, v: string) => void;
    getAttribute: (k: string) => string | null;
    addEventListener: () => void;
    querySelectorAll: (sel: string) => Node[];
    closest: () => null;
    scrollIntoView: () => void;
    showModal: () => void;
    close: () => void;
  };
  const created: Node[] = [];
  const make = (tag: string): Node => {
    const node: Node = {
      tag,
      children: [],
      attrs: {},
      textContent: "",
      className: "",
      hidden: false,
      disabled: false,
      checked: false,
      value: "",
      get firstChild() { return this.children[0] ?? null; },
      appendChild(n) { this.children.push(n); return n; },
      removeChild(n) { this.children = this.children.filter((c) => c !== n); return n; },
      setAttribute(k, v) { this.attrs[k] = String(v); },
      getAttribute(k) { return Object.hasOwn(this.attrs, k) ? this.attrs[k]! : null; },
      addEventListener() {},
      querySelectorAll() { return []; },
      closest() { return null; },
      scrollIntoView() {},
      showModal() {},
      close() {},
    };
    Object.defineProperty(node, "innerHTML", { set() { throw new Error("innerHTML"); }, get() { return ""; } });
    created.push(node);
    return node;
  };
  const byId = new Map<string, Node>();
  for (const id of ["banner", "canvas", "gaps", "violations", "diffsum", "driver", "lamp", "tokens", "resume", "pills", "follow", "states", "page", "story", "rounds", "run", "iframe", "iframe-wrap", "guard", "guard-open", "guard-ok"]) {
    const n = make("div");
    n.attrs.id = id;
    byId.set(id, n);
  }
  const root = make("body");
  root.attrs["data-page-id"] = "xss_page";
  root.attrs["data-has-rounds"] = "1";
  const doc = {
    hidden: false,
    querySelector: () => root,
    getElementById: (id: string) => byId.get(id) ?? null,
    createElement: (tag: string) => make(tag),
    querySelectorAll: () => [] as Node[],
    addEventListener: () => {},
  };
  const round = {
    round: 1,
    run_id: "run_xss",
    timestamp: "t",
    spec: { spatial: { zones: [{ zone_id: "z1", label: payload, elements: [{ element_id: "e1", label: img }] }] } },
    gaps: [{ kind: "DEAD_END", description: payload }],
    violations: [{ rule_id: "R", json_path: "$.spatial.zones[zone_id=z1]", message: img }],
    round_diff: { added_ids: [], changed_ids: [], removed_ids: [] },
  };
  const fetchStub = async (url: string) => {
    if (url.endsWith("/manifest")) return { ok: true, json: async () => ({ rounds: [{ round: 1, run_id: "run_xss", timestamp: "t" }], latest_round: 1 }) };
    if (url.includes("/rounds/")) return { ok: true, json: async () => round };
    return { ok: true, json: async () => ({ ok: true, run: { run_id: "run_xss", status: "PAUSED", stage: "AUDIT", tokens_used: 0, driver_source: "cursor_external" } }) };
  };
  class FakeEs { addEventListener() {} close() {} set onerror(_v: unknown) {} }
  const fn = new Function("document", "fetch", "EventSource", "setInterval", PLAYGROUND_JS);
  fn(doc, fetchStub, FakeEs, () => 0);
  await new Promise((r) => setTimeout(r, 30));
  const texts: string[] = [];
  const walk = (n: Node) => { texts.push(n.textContent); n.children.forEach(walk); };
  walk(byId.get("canvas")!);
  walk(byId.get("gaps")!);
  walk(byId.get("violations")!);
  expect(texts.join("\n")).toContain(payload);
  expect(texts.join("\n")).toContain(img);
  expect(created.some((n) => n.tag === "script" || n.tag === "img")).toBe(false);
});

test("wrapWireframe keeps the audit shell markers", () => {
  const html = wrapWireframe({ ok: true, page_id: "p1", source: "inline", candidate_id: null, html: "<!--wf:head--><!--wf:after-->" });
  expect(html).toContain('id="audit"');
  expect(() => wrapWireframe({ ok: true, page_id: "p1", source: "inline", candidate_id: null, html: "" })).toThrow("missing marker");
});
