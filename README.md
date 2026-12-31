# antitrash-spec

`antitrash-spec` is a standalone Living Spec compiler and Dual-Track Control Plane MCP server with a built-in model gateway and a loopback Live Playground. It runs two orthogonal deterministic tracks -- **Line A (Flow & FSM)** and **Line B (Design Core)** -- joined by a pure cross-track **Handoff Gate** before downstream frontend engineering.

Status: **Phase 1.5 Live Playground and Cursor-as-Brain loop** implemented on top of Dual-Track Phase I (76 RFC 2.1 sites across 7 Domain/SSOT Planes and 9 1-to-1 Connector Planes). All contracts under `proto/` remain `state = "DRAFT"` with `human_audit = "PENDING"`.

## Iron laws

1. **Code is a projection of spec.** Requirements, guard logic, UX flows, and design algebra live in versioned machine-checkable specs.
2. **Divergence and convergence are separate.** Isolated LLM roles expand and critique. Deterministic judges (`@P_spec_core`, `@P_design_core`, `@P_handoff_gate`) carry zero LLM dependency.
3. **Zero-bypass human sovereignty.** Both `flow_commit_version` and legacy `spec_commit_version` enforce a shared mandatory `human_signoff_ref` gate (`ERR_MISSING_HUMAN_SIGNOFF`).
4. **No heavy agent frameworks.** The FSM, scenario engine, visual algebra, layout linter, and join verifier are plain TypeScript. Thin SDKs are used only for model access, color/token compilation, and MCP transport.

## Architecture

The repository is one RFC 2.1 Leaf SPACE (`@S_antitrash_spec`). Contracts live in `proto/`, code in `impl/`, and strictly plane-local unit tests in `test/`. Domain planes never import each other. Every cross-plane call traverses a dedicated 1-to-1 Connector Plane, and shared inert types live in `@P_ssot`.

```mermaid
flowchart TD
  mcp["@P_mcp_entry"] --> c1["@P_conn_mcp_entry_orchestrator"]
  mcp --> c2["@P_conn_mcp_entry_spec_core"]
  mcp --> c5["@P_conn_mcp_entry_design_core"]
  mcp --> c6["@P_conn_mcp_entry_handoff_gate"]
  c1 --> orch["@P_orchestrator"]
  c2 --> core["@P_spec_core"]
  c5 --> design["@P_design_core"]
  c6 --> gate["@P_handoff_gate"]
  orch --> c3["@P_conn_orchestrator_spec_core"]
  orch --> c4["@P_conn_orchestrator_llm_gateway"]
  design --> c7["@P_conn_design_core_spec_core"]
  gate --> c8["@P_conn_handoff_gate_spec_core"]
  gate --> c9["@P_conn_handoff_gate_design_core"]
  c3 --> core
  c4 --> gw["@P_llm_gateway"]
  c7 --> core
  c8 --> core
  c9 --> design
```

| Plane | Responsibility | External Dependencies |
| --- | --- | --- |
| `@P_mcp_entry` | MCP stdio server, loopback Live Playground, Cursor-as-Brain prompt, and HTTP/SSE preview | `@modelcontextprotocol/sdk`, `zod`, `Bun.serve` |
| `@P_orchestrator` | Bounded five-stage adversarial loop, combinatorial scenario composer, per-round preview snapshots, and persistent sync/async run FSM | `zod` |
| `@P_spec_core` | Five-axiom judge, Living Spec store, diff, wireframe compiler | `zod` |
| `@P_llm_gateway` | Role routing, retries, budget, trace | `ai` and provider packages |
| `@P_design_core` | Deterministic HCT + Culori WCAG AA theme algebra, Open Props layout linter, subprocess-isolated Style Dictionary CSS compiler, atomic `var/design/` store | `@material/material-color-utilities`, `culori`, `style-dictionary` |
| `@P_handoff_gate` | Pure data-driven cross-track join verifier and atomic `var/handoff/` store | none (`node:crypto`, `node:fs`, `node:path`) |
| `@P_ssot` | Inert shared types, rule catalogs, design/run/handoff contracts | none |

| Connector | Direction |
| --- | --- |
| `@P_conn_mcp_entry_orchestrator` | `@P_mcp_entry` to `@P_orchestrator` |
| `@P_conn_mcp_entry_spec_core` | `@P_mcp_entry` to `@P_spec_core` |
| `@P_conn_mcp_entry_design_core` | `@P_mcp_entry` to `@P_design_core` |
| `@P_conn_mcp_entry_handoff_gate` | `@P_mcp_entry` to `@P_handoff_gate` |
| `@P_conn_orchestrator_spec_core` | `@P_orchestrator` to `@P_spec_core` |
| `@P_conn_orchestrator_llm_gateway` | `@P_orchestrator` to `@P_llm_gateway` |
| `@P_conn_design_core_spec_core` | `@P_design_core` to `@P_spec_core` |
| `@P_conn_handoff_gate_spec_core` | `@P_handoff_gate` to `@P_spec_core` |
| `@P_conn_handoff_gate_design_core` | `@P_handoff_gate` to `@P_design_core` |

There is no connector between `@P_spec_core`, `@P_design_core`, or `@P_handoff_gate` and `@P_llm_gateway`. `@B_root` reserves `boundary/` for independent verification; that directory remains absent on disk.

## Gatekeeper workflow safeguards (Phase I and Phase 1.5)

1. **Async Zombie & Split-Brain Lock (`orch_run_dispatch`)**: Encapsulated per-dispatcher lock rejects concurrent active resumes (`ERR_RUN_ALREADY_ACTIVE`); crashed-process `RUNNING` records allow takeover, overwrite `owner_pid`, and resume from `last_completed_round + 1`.
2. **Hard Resume & Cumulative Token Budget Caps (`orch_run_dispatch`)**: Enforces `resume_count < 3` (`ERR_RESUME_LIMIT_EXCEEDED`) and `tokens_used < max_tokens_budget` (`ERR_BUDGET_EXHAUSTED`) prior to any LLM call without resetting `tokens_used`.
3. **Zero-Bypass Separation of Duties (`mcp_tool_dispatch`)**: `flow_commit_version` and legacy `spec_commit_version` share one mandatory non-empty `human_signoff_ref` guard (`ERR_MISSING_HUMAN_SIGNOFF`). The Playground UI has no commit control.
4. **Subprocess Zombie Cleanup & Path-Traversal Guard (`design_css_compile`, `design_store_io`, `handoff_store_io`)**: Style Dictionary runs in an isolated Bun subprocess killed with `SIGKILL` at `timeout_ms = 15000` with unconditional `finally` temp cleanup; all artifact IDs are validated against `^[a-z0-9][a-z0-9._-]{0,63}$` (`INVALID_ARTIFACT_ID`) before any filesystem call.
5. **Data-Driven Join Flexibility (`handoff_join_verify`)**: Zero hardcoded `layout_archetype` branching; verification operates strictly over `zone_id` bijection, numeric Open Props bounds, five discrete states, WCAG contrast proofs, and semantic CSS token coverage.
6. **Playground XSS and CSP (Lock L1)**: Playground pages `/`, `/playground`, and `/preview/<page_id>` send CSP profile P1 (`script-src 'self'; style-src 'self'`). `?view=` audit shells send CSP profile P2 with `sandbox allow-scripts`. Client script writes story, labels, gaps, and violations through `textContent` or allowlisted attributes. JSON APIs send `x-content-type-options: nosniff`.
7. **Synchronous claim and cap of 4 (Lock L2)**: `claim()` runs with no preceding `await`. One server process accepts at most `MAX_CONCURRENT_RUNS = 4` pages; a fifth claim returns `ERR_CONCURRENCY_LIMIT`.
8. **Shared SSE watcher (Lock L3)**: One poller per page, 400ms interval, ping every 38 ticks, and `server.timeout(req, 0)` on `/events`. Twenty clients on one page share one timer.
9. **One server per `var/`**: The lock and the cap of 4 are per process. Run one server against one `var/` directory.

## Commands

```sh
bun install
bun test
bun run typecheck
bun run dev
```

See [development.md](development.md) for setup and runtime configuration.

## MCP surface

### Canonical tools (11) + legacy aliases (4) = 15 tools

| Tool | Track | Purpose |
| --- | --- | --- |
| `flow_propose_story` | Line A | Run the adversarial loop with per-round snapshots and persistent FSM state (`mode: "sync" \| "async"`) |
| `flow_validate` | Line A | Judge `spec_json`; `domain_packs` defaults to `["iam_authz"]` |
| `flow_resolve_scenarios` | IoC | Resolve bounded page scenarios for one Cursor-as-Brain round |
| `flow_record_round` | IoC | Judge, diff, and persist one externally driven `cursor_external` round |
| `flow_commit_version` | Line A | Commit a reviewed candidate (requires non-empty `human_signoff_ref`) |
| `workflow_get_run` | FSM | Read persisted run state and last checkpoint from `var/runs/<run_id>/state.json` |
| `workflow_resume_run` | FSM | Resume a paused, failed, or crash-zombie run from `last_completed_round + 1` |
| `design_generate_theme` | Line B | Deterministically derive WCAG AA light & dark `ThemeTokenSpec` via HCT + Culori |
| `design_propose_layout` | Line B | Propose and lint an Open Props `LayoutGridSpec` aligned 1:1 with a committed `LivingSpec` |
| `design_compile_css` | Line B | Compile stored theme/layout via isolated Style Dictionary subprocess + post-lint + SHA-256 |
| `handoff_verify_join` | Gate | Verify static cross-track join across Line A & Line B and persist verified join record |
| `spec_propose_story` | Legacy | Thin alias for synchronous candidate proposal |
| `spec_validate` | Legacy | Thin alias for `flow_validate` |
| `spec_render_wireframe` | Legacy | Compile grayscale wireframe and return file path + preview URL |
| `spec_commit_version` | Legacy | Thin alias for `flow_commit_version` (enforces the same `human_signoff_ref` guard) |

### Prompt

| Prompt | Purpose |
| --- | --- |
| `playbook_cursor_brain_loop` | Cursor-as-Brain loop: resolve scenarios, record judged rounds, halt on PASS, and wait for human `human_signoff_ref` |

### Live Playground (loopback `127.0.0.1`)

- `GET /` page index
- `GET /playground` empty Live Playground
- `GET /preview/<page_id>` Live Playground for that page
- `GET /preview/<page_id>?view=auto|committed|candidate|inline` sandboxed Phase I audit shell
- `GET /assets/playground.js` and `GET /assets/playground.css`
- `POST /api/playground/runs` start an async API/Mock run (`202`)
- `GET /api/playground/runs/<run_id>` read run state
- `POST /api/playground/runs/<run_id>/resume` resume an API/Mock run
- `GET /api/playground/preview/<page_id>/manifest`
- `GET /api/playground/preview/<page_id>/rounds/<n>`
- `GET /api/playground/preview/<page_id>/events` SSE (`round_updated`)

Mutation routes require a matching `Host`, a same-origin `Origin`, a non-`cross-site` `Sec-Fetch-Site`, `Content-Type: application/json`, and a body of at most 256 KB. `page_id` and `run_id` must match `^[a-z0-9][a-z0-9_-]{0,63}$`.

Cursor-as-Brain workflow: load `playbook_cursor_brain_loop`, call `flow_resolve_scenarios`, write a candidate, call `flow_record_round`, watch `/preview/<page_id>`, halt on `PASS`, then commit only after a human supplies `human_signoff_ref`. The API/Mock path uses `flow_propose_story` or the Playground Run button and needs `MODELS_CONFIG_PATH`.

### Canonical Phase I resources (8) + legacy aliases (3)

- `spec://flow/pages/{page_id}` (legacy: `spec://pages/{page_id}`)
- `spec://flow/axioms/schema` (legacy: `spec://axioms/schema`)
- `spec://flow/scenarios/{category}` (legacy: `spec://scenarios/{category}`)
- `spec://design/themes/{theme_id}`
- `spec://design/layouts/{page_id}`
- `spec://design/css/{theme_id}`
- `spec://handoff/{page_id}/{version}`
- `spec://runs/{run_id}/status`

## Logging

`stdout` is reserved exclusively for MCP JSON-RPC. Startup notices and errors go to `stderr` and `logs/runtime.log`. Model call traces go to `logs/llm_trace.jsonl` without keys or prompts. Style Dictionary subprocess output is piped and isolated from parent `stdout`.

## Phase 1.5 Alcove summary

`alcove/round_phase_1_5/` is closed with `plan.md`, `result.md`, and `logs/*.json`. Final probe counts: T1 IoC 5/0, T1 security 4/0, T2 dual-mode SSE 3/0, T3 chaos 7/0. Work worlds do not import `alcove/`.

## Phase II deferred scope & daylight honesty

- **`@P_design_witness` is deferred to Phase II** (not registered in `proto/root_space_bind.prg`). No headless browser, Playwright, Ladle, or `axe-core` dependency is installed.
- **`design_generate_kit`, `design_witness_kit`, and `handoff_seal_bundle`** are deferred to Phase II. Accordingly, `handoff_verify_join` records `kit_status: "DEFERRED_PHASE_II"` when `kit_version` is omitted, `readKit` returns `KIT_NOT_FOUND`, and `spec://handoff/{page_id}/{version}` returns `BUNDLE_NOT_FOUND` until a Phase II sealed bundle exists.
- `iam_authz` remains the only registered domain pack; `reference_artifacts` are passed through unparsed; `admin_shell_d12` is a built-in judge fixture.
- `flow_propose_story`, `spec_propose_story`, and Playground `POST /api/playground/runs` require `MODELS_CONFIG_PATH`. Deterministic tools (`flow_validate`, `flow_resolve_scenarios`, `flow_record_round` judging, `design_generate_theme`, `design_propose_layout`, `design_compile_css`, `handoff_verify_join`, `spec_render_wireframe`) and the plane-local unit suite run with zero paid API keys. Automated probes used a local OpenAI-compatible mock.
- No headless browser was used. CSP, iframe sandbox, and live SSE rendering need the short manual browser check in `development.md`.
- PID liveness can be fooled by PID reuse; the result is a refused resume, not a double run.
- Phase I follow-ups outside Phase 1.5 (`handoff_plane_compose` clock purity, `design_layout_lint` single-line `:root` edge case, mid-round failed-call token persistence in `orch_pipeline_run`, the missing temp-file cleanup assertion in the CSS timeout test, and four Phase I connector `.rg` type-name typos) remain for a later consolidated audit.
