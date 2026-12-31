# Phase 1.5 Alcove round result

Round id: `round_phase_1_5`
Close status: closed. All four probes report `failed: 0`.

## Final probe counts

| Probe | Tier | Passed | Failed | Log |
| --- | --- | --- | --- | --- |
| `p15-01-probe-ioc-loop` | T1 | 5 | 0 | `logs/t1_ioc_loop.json` |
| `p15-02-probe-playground-security` | T1 | 4 | 0 | `logs/t1_playground_security.json` |
| `p15-03-probe-dual-mode-sse` | T2 | 3 | 0 | `logs/t2_dual_mode_sse.json` |
| `p15-04-probe-chaos-concurrency` | T3 | 7 | 0 | `logs/t3_chaos_concurrency.json` |

Commands used for the closing run:

```sh
bun alcove/round_phase_1_5/run_probe.ts --tier 1 --wall-timeout 10 --req-timeout 2 --max-fail 1
bun alcove/round_phase_1_5/run_probe.ts --tier 2 --wall-timeout 120 --req-timeout 5 --max-fail 5
bun alcove/round_phase_1_5/run_probe.ts --tier 3 --wall-timeout 60 --req-timeout 10 --max-fail 1
```

Closing wall times: T1 `elapsed_ms=370`, T2 `elapsed_ms=12014`, T3 `elapsed_ms=8249`. All three processes exited 0. Probe summaries stayed within 50 lines.

## Counterexamples recorded during this round

These failures occurred while the round was still open. Assertions were not weakened. The final logs above are the passing re-runs.

1. First T2 run: the async mock case ended `FAILED` with `SCHEMA_REPAIR_EXHAUSTED`. Cause: the local mock compiler returned a Living Spec missing `deny_behavior` while the mock config set `max_schema_repairs = 0`. Fix: the mock compiler now leaves the fixture schema-valid except for a judge-RETRY gap on the first compiler reply.
2. First T2 run: `flow_record_round` SSE for `page_ext` missed `round_updated`. Cause: the in-memory MCP recorder wrote `preview2` while the live watcher observed the boot preview directory. Fix: T2 registers tools with `booted.ctx` so the recorder and watcher share one preview directory.
3. First T2 run: SSE `round_updated` was asserted before the stream was flushed. Fix: wait up to 3 seconds for `round_updated`, then abort and assert.
4. T1 security initially omitted the JSON XSS payload check required by the Phase 1.5 plan. The probe was extended with `xss payload stays json` and T1, T2, and T3 were re-run in order. The closing T1 security log records 4 passed / 0 failed.

No remaining counterexample is open.

## Coverage notes

- T1 IoC covers the playbook prompt, deterministic `flow_resolve_scenarios`, RETRY then PASS `flow_record_round`, and the `human_signoff_ref` commit gate.
- T1 security covers MCP stdout JSON-RPC isolation, Host/Origin/Content-Type/body/path guards, JSON XSS payloads with `nosniff`, and CSP profiles P1/P2 plus `/assets/` routes.
- T2 covers a 12s idle SSE stream, async API/Mock start plus resume, and Cursor-as-Brain external-round SSE.
- T3 covers 16 colliding writers, 16 same-page starts, the cap of 4, 16 external round writers, live PID rejection plus SIGKILL zombie takeover, corrupt `state.json` (`RUN_STATE_CORRUPT`), and 20-client SSE churn with one live timer.
- Paid external LLM endpoints were not called. Automated model traffic used a local OpenAI-compatible HTTP mock.
- No headless browser was run. CSP and iframe sandboxing were checked by headers and script-level tests only.
