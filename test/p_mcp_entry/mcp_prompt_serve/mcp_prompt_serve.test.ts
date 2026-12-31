import { afterAll, expect, test } from "bun:test";
import { Client } from "@modelcontextprotocol/sdk/client/index.js";
import { InMemoryTransport } from "@modelcontextprotocol/sdk/inMemory.js";
import { McpServer } from "@modelcontextprotocol/sdk/server/mcp.js";
import { registerPrompts } from "../../../impl/p_mcp_entry/mcp_prompt_serve/mcp_prompt_serve";

const server = new McpServer({ name: "p", version: "0" });
registerPrompts(server, {
  paths: { store_dir: "/tmp", trace_path: "/tmp/t" },
  preview_dir: "/tmp",
  preview_port: 4173,
  preview_origin: "http://127.0.0.1:4173",
});
const client = new Client({ name: "t", version: "0" });
const [a, b] = InMemoryTransport.createLinkedPair();
await Promise.all([server.connect(a), client.connect(b)]);

afterAll(async () => {
  await client.close();
});

test("registers playbook_cursor_brain_loop and clamps max_rounds", async () => {
  const listed = await client.listPrompts();
  expect(listed.prompts.map((p) => p.name)).toEqual(["playbook_cursor_brain_loop"]);
  const got = await client.getPrompt({
    name: "playbook_cursor_brain_loop",
    arguments: { page_id: "admin_shell_d12", user_story: "review the shell", max_rounds: "9" },
  });
  const text = (got.messages[0]!.content as { text: string }).text;
  expect(text).toContain("admin_shell_d12");
  expect(text).toContain("Loop round = 1..5");
  expect(text).toContain("flow_resolve_scenarios");
  expect(text).toContain("flow_record_round");
  expect(text).toContain("human_signoff_ref");
  expect(text).toContain("http://127.0.0.1:4173/preview/admin_shell_d12");
});

test("rejects an invalid page_id", async () => {
  await expect(client.getPrompt({ name: "playbook_cursor_brain_loop", arguments: { page_id: "../x" } })).rejects.toThrow("page_id is invalid");
});
