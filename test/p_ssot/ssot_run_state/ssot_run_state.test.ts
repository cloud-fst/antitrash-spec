import { expect, test } from "bun:test";
import {
  DEFAULT_MAX_TOKENS_BUDGET,
  MAX_CONCURRENT_RUNS,
  MAX_RESUMES,
  PLAYGROUND_MAX_ROUNDS,
  RUN_MODES,
  RUN_STAGES,
  RUN_STATUSES,
} from "../../../impl/p_ssot/ssot_run_state/ssot_run_state";

// DUMMY: ssot_run_state declares inert types and constants only; executable body count is 0.
export const DUMMY = true;

test("exports closed FSM constants and MAX_RESUMES cap", () => {
  expect(MAX_RESUMES).toBe(3);
  expect(MAX_CONCURRENT_RUNS).toBe(4);
  expect(PLAYGROUND_MAX_ROUNDS).toBe(5);
  expect(DEFAULT_MAX_TOKENS_BUDGET).toBeGreaterThan(0);
  expect([...RUN_MODES]).toEqual(["sync", "async"]);
  expect([...RUN_STATUSES]).toContain("AWAITING_HUMAN_SIGNOFF");
  expect([...RUN_STAGES]).toContain("FINALIZE");
});
