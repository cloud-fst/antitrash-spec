import { expect, spyOn, test } from "bun:test";
import { mkdtempSync, readFileSync } from "node:fs";
import { tmpdir } from "node:os";
import { join } from "node:path";
import { Client } from "@modelcontextprotocol/sdk/client/index.js";
import { InMemoryTransport } from "@modelcontextprotocol/sdk/inMemory.js";
import { BootError, bootServer } from "../../../impl/p_mcp_entry/mcp_server_boot/mcp_server_boot";

const dir = mkdtempSync(join(tmpdir(), "boot-"));
const env = { PREVIEW_PORT: "0", SPEC_STORE_DIR: join(dir, "s"), RUNTIME_LOG_PATH: join(dir, "run.log") };

test("boots MCP and preview and logs to stderr", async () => {
  const log = spyOn(console, "error").mockImplementation(() => {});
  const [a, b] = InMemoryTransport.createLinkedPair();
  const booted = await bootServer(env, a);
  try {
    const client = new Client({ name: "t", version: "0" });
    await client.connect(b);
    expect((await client.listTools()).tools).toHaveLength(15);
    expect((await client.listPrompts()).prompts.map((p) => p.name)).toEqual(["playbook_cursor_brain_loop"]);
    expect((await fetch(`${booted.ctx.preview_origin}/preview/admin_shell_d12`)).status).toBe(200);
    expect(log.mock.calls.map((c) => String(c[0])).join("\n")).toContain("MCP server ready");
    expect(readFileSync(env.RUNTIME_LOG_PATH, "utf8")).toContain("MCP server ready");
    await expect(bootServer({ ...env, PREVIEW_PORT: String(booted.ctx.preview_port) })).rejects.toBeInstanceOf(BootError);
  } finally {
    await booted.close();
    log.mockRestore();
  }
  await expect(bootServer({ ...env, PREVIEW_PORT: "abc" })).rejects.toThrow("Invalid PREVIEW_PORT");
});
