import { afterAll, beforeAll, expect, test } from "bun:test";
import { Client } from "@modelcontextprotocol/sdk/client/index.js";
import { InMemoryTransport } from "@modelcontextprotocol/sdk/inMemory.js";
import { McpServer } from "@modelcontextprotocol/sdk/server/mcp.js";
import { registerResources } from "../../../impl/p_mcp_entry/mcp_resource_serve/mcp_resource_serve";

const client = new Client({ name: "t", version: "0" });
const read = async (uri: string) =>
  JSON.parse(
    ((await client.readResource({ uri })).contents[0] as { text: string }).text,
  );

beforeAll(async () => {
  const server = new McpServer({ name: "s", version: "0" });
  registerResources(server, {
    paths: { store_dir: "/nonexistent-store", trace_path: "/nonexistent/t" },
    preview_dir: "/nonexistent",
    preview_port: 0,
    preview_origin: "",
    runs_dir: "/nonexistent-runs",
    design_dir: "/nonexistent-design",
    handoff_dir: "/nonexistent-handoff",
  });
  const [a, b] = InMemoryTransport.createLinkedPair();
  await Promise.all([server.connect(a), client.connect(b)]);
});
afterAll(() => client.close());

test("registers canonical Phase I resources plus legacy aliases", async () => {
  const templates = (await client.listResourceTemplates()).resourceTemplates
    .map((t) => t.uriTemplate)
    .sort();
  expect(templates).toEqual([
    "spec://design/css/{theme_id}",
    "spec://design/layouts/{page_id}",
    "spec://design/themes/{theme_id}",
    "spec://flow/pages/{page_id}",
    "spec://flow/scenarios/{category}",
    "spec://handoff/{page_id}/{version}",
    "spec://pages/{page_id}",
    "spec://runs/{run_id}/status",
    "spec://scenarios/{category}",
  ]);
  const uris = (await client.listResources()).resources.map((r) => r.uri);
  expect(uris).toContain("spec://axioms/schema");
  expect(uris).toContain("spec://flow/axioms/schema");
  expect(uris).toContain("spec://pages/admin_shell_d12");
  expect(uris).toContain("spec://flow/pages/admin_shell_d12");
});

test("serves canonical flow/* and legacy pages, axioms, and scenarios", async () => {
  expect((await read("spec://pages/admin_shell_d12")).spatial.page_id).toBe("admin_shell_d12");
  expect((await read("spec://flow/pages/admin_shell_d12")).spatial.page_id).toBe("admin_shell_d12");
  expect((await read("spec://axioms/schema")).core_rules).toHaveLength(12);
  expect((await read("spec://flow/axioms/schema")).core_rules).toHaveLength(12);

  const nng = await read("spec://flow/scenarios/nng");
  expect(nng[0].category).toBe("nng");
  expect(typeof nng[0].precondition).toBe("string");
  expect(typeof nng[0].trigger).toBe("string");
  expect(typeof nng[0].expected_invariant).toBe("string");
  expect(typeof nng[0].common_trap).toBe("string");
  expect(typeof nng[0].axes.guideline_ref).toBe("string");

  const all = await read("spec://scenarios/all");
  expect(all.length).toBeGreaterThan(0);
  expect(all.length).toBeLessThanOrEqual(8);
});

test("rejects unknown pages, categories, design artifacts, runs, and unsealed handoff bundles", async () => {
  await expect(client.readResource({ uri: "spec://pages/missing" })).rejects.toThrow("PAGE_NOT_FOUND");
  await expect(client.readResource({ uri: "spec://scenarios/nope" })).rejects.toThrow("INVALID_SCENARIO_QUERY");
  await expect(client.readResource({ uri: "spec://design/themes/missing" })).rejects.toThrow("THEME_NOT_FOUND");
  await expect(client.readResource({ uri: "spec://design/layouts/missing" })).rejects.toThrow("LAYOUT_NOT_FOUND");
  await expect(client.readResource({ uri: "spec://design/css/missing" })).rejects.toThrow("CSS_NOT_FOUND");
  await expect(client.readResource({ uri: "spec://handoff/admin_shell_d12/1" })).rejects.toThrow("BUNDLE_NOT_FOUND");
  await expect(client.readResource({ uri: "spec://runs/run_missing/status" })).rejects.toThrow("RUN_NOT_FOUND");
});
