import { expect, test } from "bun:test";
import { mkdtempSync, rmSync } from "node:fs";
import { tmpdir } from "node:os";
import { join } from "node:path";
import {
  assertSafeRunId,
  createRunStore,
  mintRunId,
  RunStoreError,
} from "../../../impl/p_orchestrator/orch_run_store/orch_run_store";

test("mints valid run IDs and persists RunStateRecord atomically", () => {
  const dir = mkdtempSync(join(tmpdir(), "runstore-"));
  try {
    const store = createRunStore();
    const id = mintRunId();
    expect(assertSafeRunId(id)).toBe(id);

    const record = {
      run_id: id,
      page_id: "p1",
      mode: "sync" as const,
      status: "RUNNING" as const,
      stage: "INIT" as const,
      owner_pid: process.pid,
      created_at: "2026-12-30T00:00:00.000Z",
      updated_at: "2026-12-30T00:00:00.000Z",
      last_completed_round: 0,
      max_rounds: 3,
      resume_count: 0,
      tokens_used: 0,
      max_tokens_budget: 10000,
      request: { page_id: "p1", user_story: "story", max_rounds: 3, reference_artifacts: [] },
      checkpoint: null,
      final_result: null,
      last_error: null,
    };
    store.write(dir, record);
    expect(store.read(dir, id)).toEqual(record);
    expect(store.read(dir, "run_missing_1")).toBeNull();
  } finally {
    rmSync(dir, { recursive: true, force: true });
  }
});

test("rejects traversal and unsafe run_id values", () => {
  expect(() => assertSafeRunId("../etc")).toThrow(RunStoreError);
  expect(() => assertSafeRunId("a/b")).toThrow(RunStoreError);
  expect(() => assertSafeRunId("UPPER")).toThrow(RunStoreError);
});
