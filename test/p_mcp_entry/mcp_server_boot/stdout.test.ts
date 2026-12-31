import { expect, test } from "bun:test";
import { mkdtempSync } from "node:fs";
import { tmpdir } from "node:os";
import { join, resolve } from "node:path";

const entry = resolve(import.meta.dir, "../../../impl/p_mcp_entry/mcp_server_boot/mcp_server_boot.ts");

function spawn(port: string) {
  const dir = mkdtempSync(join(tmpdir(), "stdio-"));
  return Bun.spawn([process.execPath, entry], {
    cwd: dir,
    env: { PATH: process.env.PATH ?? "", PREVIEW_PORT: port, SPEC_STORE_DIR: join(dir, "s"), RUNTIME_LOG_PATH: join(dir, "r.log") },
    stdin: "pipe",
    stdout: "pipe",
    stderr: "pipe",
  });
}

test("stdout carries only JSON-RPC while boot notices go to stderr", async () => {
  const proc = spawn("0");
  proc.stdin.write(JSON.stringify({ jsonrpc: "2.0", id: 1, method: "initialize", params: { protocolVersion: "2025-03-26", capabilities: {}, clientInfo: { name: "t", version: "0" } } }) + "\n");
  proc.stdin.flush();
  const reader = proc.stdout.getReader();
  let out = "";
  while (!out.includes("\n")) {
    const { value, done } = await reader.read();
    if (done) break;
    out += new TextDecoder().decode(value);
  }
  proc.stdin.end();
  for (;;) {
    const { value, done } = await reader.read();
    if (done) break;
    out += new TextDecoder().decode(value);
  }
  expect(await proc.exited).toBe(0);
  const lines = out.trim().split("\n").map((l) => JSON.parse(l));
  expect(lines).toHaveLength(1);
  expect(lines[0]).toMatchObject({ jsonrpc: "2.0", id: 1 });
  const err = await new Response(proc.stderr).text();
  expect(err).toContain("[preview] listening on http://127.0.0.1:");
  expect(err).toContain("[boot] MCP server ready");
});

test("an occupied port fails on stderr and leaves stdout empty", async () => {
  const blocker = Bun.serve({ hostname: "127.0.0.1", port: 0, fetch: () => new Response("") });
  try {
    const proc = spawn(String(blocker.port));
    expect(await proc.exited).toBe(1);
    expect(await new Response(proc.stdout).text()).toBe("");
    expect(await new Response(proc.stderr).text()).toContain(`Cannot bind preview server on 127.0.0.1:${blocker.port}`);
  } finally {
    blocker.stop(true);
  }
});
