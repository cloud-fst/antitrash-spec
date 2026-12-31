/** Registers the Cursor-as-Brain MCP prompt. */

import type { McpServer } from "@modelcontextprotocol/sdk/server/mcp.js";
import { z } from "zod";
import type { EntryContext } from "../../p_ssot/ssot_mcp_contract/ssot_mcp_contract";
import { PLAYGROUND_MAX_ROUNDS, SAFE_ID_PATTERN } from "../../p_ssot/ssot_run_state/ssot_run_state";

const PAGE_ID = new RegExp(SAFE_ID_PATTERN);

function parseRounds(raw: string | undefined): number {
  if (raw === undefined || raw === "") return PLAYGROUND_MAX_ROUNDS;
  if (!/^-?\d+$/.test(raw)) throw new Error("max_rounds must be an integer.");
  return Math.min(PLAYGROUND_MAX_ROUNDS, Math.max(1, Number(raw)));
}

function playbook(pageId: string, story: string, maxRounds: number, origin: string): string {
  return [
    `You are the Cursor-as-Brain driver for page ${pageId}.`,
    story ? `User story: ${story}` : "User story: (none supplied).",
    `1. Read spec://flow/pages/${pageId} and spec://flow/axioms/schema.`,
    `2. Loop round = 1..${maxRounds}:`,
    "   Step A. Draft the Living Spec for this round.",
    "   Step B. Call flow_resolve_scenarios and list critic_gaps (at least 5).",
    "   Step C. Compile JSON and call flow_record_round. Halt immediately when status is PASS.",
    "   If flow_record_round returns ERR_CONCURRENCY_LIMIT or ERR_RUN_ALREADY_ACTIVE, wait and retry the same round.",
    `3. Print ${origin}/preview/${pageId} for human review.`,
    "Do not call flow_commit_version until the human supplies human_signoff_ref.",
  ].join("\n");
}

export function registerPrompts(server: McpServer, ctx: EntryContext): void {
  server.registerPrompt(
    "playbook_cursor_brain_loop",
    {
      description: "Cursor-as-Brain loop: resolve scenarios, record judged rounds, and stop for human signoff.",
      argsSchema: {
        page_id: z.string().optional(),
        user_story: z.string().optional(),
        max_rounds: z.string().optional(),
      },
    },
    (args) => {
      const pageId = args.page_id ?? "";
      if (pageId !== "" && !PAGE_ID.test(pageId)) throw new Error("page_id is invalid.");
      const maxRounds = parseRounds(args.max_rounds);
      const origin = ctx.preview_origin || "http://127.0.0.1";
      const text = playbook(pageId || "<page_id>", args.user_story ?? "", maxRounds, origin);
      return { messages: [{ role: "user", content: { type: "text", text } }] };
    },
  );
}
