# Phase 1.5 Alcove round plan

Round id: `round_phase_1_5`
Scope: Live Playground, Cursor-as-Brain IoC tools, per-process lock/cap, and SSE watcher.
Work worlds (`proto/`, `impl/`, `test/`) and `package.json` do not import this directory.

## Probe catalog

- id: `p15-01-probe-ioc-loop`
  tier: `T1`
  wall_timeout_s: 10
  req_timeout_s: 2
  max_fail: 1
  dataset_pin: `ioc_loop_smoke_v1@local`
  output_json: `alcove/round_phase_1_5/logs/t1_ioc_loop.json`

- id: `p15-02-probe-playground-security`
  tier: `T1`
  wall_timeout_s: 10
  req_timeout_s: 2
  max_fail: 1
  dataset_pin: `playground_security_smoke_v1@local`
  output_json: `alcove/round_phase_1_5/logs/t1_playground_security.json`

- id: `p15-03-probe-dual-mode-sse`
  tier: `T2`
  wall_timeout_s: 120
  req_timeout_s: 5
  max_fail: 5
  dataset_pin: `dual_mode_sse_conformance_v1@local`
  output_json: `alcove/round_phase_1_5/logs/t2_dual_mode_sse.json`

- id: `p15-04-probe-chaos-concurrency`
  tier: `T3`
  wall_timeout_s: 60
  req_timeout_s: 10
  max_fail: 1
  dataset_pin: `chaos_concurrency_v1@local`
  output_json: `alcove/round_phase_1_5/logs/t3_chaos_concurrency.json`

## Execution order

1. Run T1 both probes. T2 is blocked until both T1 logs report `failed: 0`.
2. Run T2 against a local OpenAI-compatible mock bound through `MODELS_CONFIG_PATH`.
3. Run T3 chaos/concurrency after T2 reports `failed: 0`.
4. Close this round with `plan.md`, `result.md`, and `logs/*.json`.

## Runner

```sh
bun alcove/round_phase_1_5/run_probe.ts --tier 1 --wall-timeout 10 --req-timeout 2 --max-fail 1
bun alcove/round_phase_1_5/run_probe.ts --tier 2 --wall-timeout 120 --req-timeout 5 --max-fail 5
bun alcove/round_phase_1_5/run_probe.ts --tier 3 --wall-timeout 60 --req-timeout 10 --max-fail 1
```

Stdout is a summary of at most 50 lines. Full case breakdowns write to the JSON logs.
