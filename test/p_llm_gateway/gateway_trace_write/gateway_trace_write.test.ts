import { expect, test } from "bun:test";
import { mkdtempSync, readFileSync } from "node:fs";
import { tmpdir } from "node:os";
import { join } from "node:path";
import { createTraceSink, TraceError } from "../../../impl/p_llm_gateway/gateway_trace_write/gateway_trace_write";

const rec: any = { role: "critic", round: 1, provider: "gemini", model_id: "m", tokens_in: 1, tokens_out: 2, latency_ms: 3, retry_count: 0, schema_retry_count: 1, outcome: "OK" };

test("appends one line per call and drops unknown fields", () => {
  const path = join(mkdtempSync(join(tmpdir(), "trace-")), "logs", "t.jsonl");
  const sink = createTraceSink(path);
  sink({ ...rec, api_key: "sk-secret", headers: { authorization: "Bearer x" } });
  sink(rec);
  const text = readFileSync(path, "utf8");
  expect(text).not.toContain("sk-secret");
  expect(text).not.toContain("Bearer");
  const lines = text.trim().split("\n");
  expect(lines).toHaveLength(2);
  expect(JSON.parse(lines[0]!)).toMatchObject(rec);
});

test("wraps write errors", () => {
  expect(() => createTraceSink("/proc/nope/t.jsonl")(rec)).toThrow(TraceError);
});
