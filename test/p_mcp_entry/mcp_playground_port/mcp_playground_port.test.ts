import { expect, test } from "bun:test";
import type { IndexPageView, PlaygroundPageView, RoundUpdatedEvent } from "../../../impl/p_mcp_entry/mcp_playground_port/mcp_playground_port";

// DUMMY: mcp_playground_port declares type aliases only; executable body count is 0.
export const DUMMY = true;

test("playground port views stay closed data shapes", () => {
  const index: IndexPageView = { page_ids: ["admin_shell_d12"] };
  const page: PlaygroundPageView = { page_id: "admin_shell_d12", has_rounds: false };
  const event: RoundUpdatedEvent = { page_id: "admin_shell_d12", updated_at: "", latest_round: null };
  expect(index.page_ids).toHaveLength(1);
  expect(page.has_rounds).toBe(false);
  expect(event.latest_round).toBeNull();
});
