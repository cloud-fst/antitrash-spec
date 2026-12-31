/** Append-only JSONL trace. Only whitelisted fields are written. */

import { appendFileSync, mkdirSync } from "node:fs";
import { dirname } from "node:path";
import type { TraceRecord, TraceSink } from "../gateway_trace_port/gateway_trace_port";

export class TraceError extends Error {
  constructor(message: string) {
    super(message);
    this.name = "TraceError";
  }
}

export function createTraceSink(path: string): TraceSink {
  return (r: TraceRecord) => {
    const line = {
      ts: new Date().toISOString(),
      role: r.role,
      round: r.round,
      provider: r.provider,
      model_id: r.model_id,
      tokens_in: r.tokens_in,
      tokens_out: r.tokens_out,
      latency_ms: r.latency_ms,
      retry_count: r.retry_count,
      schema_retry_count: r.schema_retry_count,
      outcome: r.outcome,
    };
    try {
      mkdirSync(dirname(path), { recursive: true });
      appendFileSync(path, `${JSON.stringify(line)}\n`);
    } catch (err) {
      throw new TraceError(`Cannot write trace ${path}: ${(err as Error).message}`);
    }
  };
}
