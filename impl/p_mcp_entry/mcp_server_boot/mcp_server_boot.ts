/** Process entry. stdout belongs to MCP JSON-RPC; everything else goes to stderr and the runtime log. */

import { appendFileSync, mkdirSync } from "node:fs";
import { dirname, resolve } from "node:path";
import { McpServer } from "@modelcontextprotocol/sdk/server/mcp.js";
import { StdioServerTransport } from "@modelcontextprotocol/sdk/server/stdio.js";
import type { Transport } from "@modelcontextprotocol/sdk/shared/transport.js";
import type { EntryContext } from "../../p_ssot/ssot_mcp_contract/ssot_mcp_contract";
import { startPreviewServer, type PreviewServer } from "../mcp_preview_serve/mcp_preview_serve";
import { registerPrompts } from "../mcp_prompt_serve/mcp_prompt_serve";
import { registerResources } from "../mcp_resource_serve/mcp_resource_serve";
import { registerTools } from "../mcp_tool_dispatch/mcp_tool_dispatch";

type Env = Readonly<Record<string, string | undefined>>;
export type BootedServer = { readonly ctx: EntryContext; readonly close: () => Promise<void> };

export class BootError extends Error {
  constructor(message: string) {
    super(message);
    this.name = "BootError";
  }
}

function setting(env: Env, key: string, fallback: string): string {
  return env[key] || fallback;
}

function parsePort(raw: string): number {
  const port = Number(raw);
  if (!/^\d+$/.test(raw) || port > 65535) throw new BootError(`Invalid PREVIEW_PORT ${JSON.stringify(raw)}.`);
  return port;
}

function logger(path: string): (line: string) => void {
  return (line) => {
    console.error(line);
    try {
      mkdirSync(dirname(path), { recursive: true });
      appendFileSync(path, `${new Date().toISOString()} ${line}\n`);
    } catch (err) {
      console.error(`[boot] cannot write runtime log ${path}: ${(err as Error).message}`);
    }
  };
}

export async function bootServer(env: Env, transport: Transport = new StdioServerTransport()): Promise<BootedServer> {
  const log = logger(setting(env, "RUNTIME_LOG_PATH", "logs/runtime.log"));
  const previewDir = resolve(setting(env, "PREVIEW_DIR", "var/preview"));
  const runsDir = resolve(setting(env, "RUN_STORE_DIR", "var/runs"));
  const designDir = resolve(setting(env, "DESIGN_STORE_DIR", "var/design"));
  const handoffDir = resolve(setting(env, "HANDOFF_STORE_DIR", "var/handoff"));

  const base: EntryContext = {
    paths: {
      store_dir: setting(env, "SPEC_STORE_DIR", "var/specs"),
      trace_path: setting(env, "LLM_TRACE_PATH", "logs/llm_trace.jsonl"),
      runs_dir: runsDir,
      preview_dir: previewDir,
    },
    preview_dir: previewDir,
    preview_port: parsePort(setting(env, "PREVIEW_PORT", "4173")),
    preview_origin: "",
    runs_dir: runsDir,
    design_dir: designDir,
    handoff_dir: handoffDir,
  };
  let preview: PreviewServer;
  try {
    preview = startPreviewServer(base);
  } catch (err) {
    log(`[boot] ${(err as Error).message}`);
    throw new BootError((err as Error).message);
  }
  log(`[boot] preview ready at ${preview.origin}`);
  const ctx: EntryContext = { ...base, preview_port: preview.port, preview_origin: preview.origin };
  const server = new McpServer({ name: "antitrash-spec", version: "0.2.0" });
  registerResources(server, ctx);
  registerTools(server, ctx);
  registerPrompts(server, ctx);
  const close = async () => {
    preview.stop();
    await server.close();
  };
  server.server.onclose = () => preview.stop();
  try {
    await server.connect(transport);
  } catch (err) {
    preview.stop();
    throw err;
  }
  log("[boot] MCP server ready");
  return { ctx, close };
}

if (import.meta.main) {
  bootServer(process.env).then(
    (booted) => {
      const stop = () => void booted.close().finally(() => process.exit(0));
      process.on("SIGINT", stop);
      process.on("SIGTERM", stop);
      process.stdin.on("end", stop);
      process.stdin.on("close", stop);
    },
    (err: Error) => {
      console.error(`[boot] startup failed: ${err.message}`);
      process.exit(1);
    },
  );
}
