# Development

## Setup

Bun 1.2.5 or newer is required.

```sh
bun install
cp .env.example .env
```

## Verify

```sh
bun test
bun run typecheck
```

All 186 unit tests across 83 files are strictly plane-local and need no API keys or paid external network access beyond loopback.

## Model routing

Model routing is needed for `flow_propose_story`, `spec_propose_story`, `workflow_resume_run` of an API/Mock run, and Playground `POST /api/playground/runs`. All Line B (`design_*`), Handoff Gate (`handoff_verify_join`), validation (`flow_validate`), Cursor-as-Brain (`flow_resolve_scenarios`, `flow_record_round`), and wireframe preview tools run deterministically with zero model keys.

```sh
mkdir -p var
cp impl/p_llm_gateway/gateway_route_load/models.example.json var/models.json
```

Edit `var/models.json` so that `generator`, `critic`, and `compiler` each name a `provider` (`openai_compatible`, `gemini`, or `anthropic`), a `model_id`, and a `temperature`. `openai_compatible` requires `base_url`, which also covers vLLM, Ollama, and LiteLLM. Put keys in `.env` under the variable named by `api_key_env`. Set `api_key_env` to `null` for a keyless `openai_compatible` endpoint.

## Run

```sh
bun run dev
```

The process serves MCP over stdio and the Live Playground at `http://127.0.0.1:4173/playground`. Open `http://127.0.0.1:4173/preview/admin_shell_d12` for the built-in fixture Playground. Add `?view=auto` for the Phase I audit shell. The server binds `127.0.0.1` only.

MCP clients must treat `stdout` as JSON-RPC only. All other output goes to `stderr` and `logs/runtime.log`. If the preview port is taken, the process reports the conflict on `stderr` and exits.

Run one server process per `var/` directory. The in-process lock and the cap of 4 (`ERR_CONCURRENCY_LIMIT`) do not coordinate two processes that share the same store.

### Cursor-as-Brain

1. Configure the MCP client, then request prompt `playbook_cursor_brain_loop` with `page_id` and optional `user_story` / `max_rounds`.
2. For each round, call `flow_resolve_scenarios`, draft the Living Spec, and call `flow_record_round`.
3. Watch `http://127.0.0.1:4173/preview/<page_id>`. Halt when `flow_record_round` returns `PASS`.
4. Commit only after a human supplies `human_signoff_ref` to `flow_commit_version`.

### API/Mock Playground

Set `MODELS_CONFIG_PATH` (default example: `var/models.json`). Press Run in the Playground, or `POST /api/playground/runs` with a matching `Origin` and `Content-Type: application/json`. Resume with the Resume button or `POST /api/playground/runs/<run_id>/resume`. `cursor_external` runs cannot be resumed through the API path (`ERR_RUN_DRIVER_MISMATCH`).

### Manual browser check (not an automated pass)

1. Open `http://127.0.0.1:4173/preview/admin_shell_d12` and confirm the three-column UI renders under CSP profile P1 (no inline script or style).
2. Confirm the sandboxed iframe loads `?view=auto` and remains sandboxed.
3. Start a run or record a round and confirm the page updates live over SSE without a refresh.

## HTTP guards

Mutation routes (`POST /api/playground/runs`, `POST /api/playground/runs/<run_id>/resume`) require:

- `Host` name `127.0.0.1` or `localhost`, with an empty port or the bound port
- `Origin` equal to `http://127.0.0.1:<bound-port>` or `http://localhost:<bound-port>`
- `Sec-Fetch-Site` other than `cross-site`
- `Content-Type` media type exactly `application/json` (parameters such as `charset` are allowed; comparison is case-insensitive)
- JSON body at most 256 KB

JSON responses send `x-content-type-options: nosniff`. Invalid `page_id` / `run_id` values, including `..%2f`, return 400.

Example MCP client entry:

```json
{
  "mcpServers": {
    "antitrash-spec": {
      "command": "bun",
      "args": ["run", "--cwd", "/absolute/path/to/antitrash-spec", "impl/p_mcp_entry/mcp_server_boot/mcp_server_boot.ts"]
    }
  }
}
```

## Tool inputs

| Tool | Required | Optional |
| --- | --- | --- |
| `flow_propose_story` | `page_id`, `user_story` | `max_rounds` (1-5, default 3), `domain_packs`, `reference_artifacts`, `mode` (`sync` \| `async`, default `sync`), `max_tokens_budget` |
| `flow_validate` / `spec_validate` | `spec_json` | `domain_packs` (default `["iam_authz"]`) |
| `flow_resolve_scenarios` | `page_id`, `round_index` | `base_spec`, `draft_summary`, `hotspot_zones`, `max_scenarios` (1-12, default 8) |
| `flow_record_round` | `page_id`, `round_index`, `candidate_spec`, `critic_gaps` | `run_id`, `domain_packs`, `e2e_scenarios` |
| `flow_commit_version` / `spec_commit_version` | `page_id`, `candidate_id`, `reviewer`, `human_signoff_ref` | none (`human_signoff_ref` is mandatory on both tools; missing or blank returns `ERR_MISSING_HUMAN_SIGNOFF`) |
| `workflow_get_run` | `run_id` | none |
| `workflow_resume_run` | `run_id` | `mode` (`sync` \| `async`) |
| `design_generate_theme` | `seed_hex`, `theme_id` | `brand_name` |
| `design_propose_layout` | `page_id`, `layout_archetype` (`dual_rail_shell` \| `list_with_drawer` \| `troubleshooter_split`) | none |
| `design_compile_css` | `theme_id` | `page_id` |
| `handoff_verify_join` | `page_id`, `theme_id` | `kit_version` (omitting records `kit_status: "DEFERRED_PHASE_II"`) |
| `spec_propose_story` | `page_id`, `user_story` | `max_rounds` (1-5, default 3), `reference_artifacts` (default `[]`) |
| `spec_render_wireframe` | `page_id` | `spec_json`, `view` (`auto`, `committed`, `candidate`) |

`spec_json` and `candidate_spec` accept a JSON object or a JSON string. `/preview/<page_id>` is the Live Playground. The Phase I audit shell is `/preview/<page_id>?view=auto` (also `committed`, `candidate`, or `inline`).

## Environment

| Key | Default |
| --- | --- |
| `PREVIEW_PORT` | `4173` |
| `PREVIEW_DIR` | `var/preview` |
| `SPEC_STORE_DIR` | `var/specs` |
| `RUN_STORE_DIR` | `var/runs` |
| `DESIGN_STORE_DIR` | `var/design` |
| `HANDOFF_STORE_DIR` | `var/handoff` |
| `LLM_TRACE_PATH` | `logs/llm_trace.jsonl` |
| `RUNTIME_LOG_PATH` | `logs/runtime.log` |
| `MODELS_CONFIG_PATH` | none; required for model calls |

## Runtime files (all ignored under `/var/` and `/logs/`)

- `var/specs/<page_id>.spec.json`: committed Living Spec
- `var/specs/<page_id>/`: candidate, `spec_diff.json`, audit record, and immutable `v<N>` history with `handoff_diff.json`
- `var/runs/<run_id>/state.json`: persisted FSM run state, `owner_pid`, `resume_count`, cumulative `tokens_used`, and last round checkpoint
- `var/preview/<page_id>/`: per-round snapshots (`round_<n>.json`, `manifest.json` with `latest_round` and `driver_source`)
- `var/preview/<page_id>.html` and `var/preview/<page_id>.inline.html`: rendered wireframe snapshots used by `?view=`
- `var/design/themes/<theme_id>.json`, `var/design/layouts/<page_id>.json`, `var/design/css/<theme_id>/`: Line B deterministic visual algebra, layout grids, and compiled CSS bundles
- `var/handoff/joins/<page_id>/<join_id>.json`: verified cross-track join records (sealed `bundles/` deferred to Phase II)
- `logs/`: traces and runtime log

## Alcove

Phase 1.5 probes live in `alcove/round_phase_1_5/`. Work worlds must not import that directory. Closing artifacts: `plan.md`, `result.md`, `logs/*.json`.

## Phase II deferred capabilities

The following components remain deferred to Phase II:

- `@P_design_witness` plane and its 3 connectors
- Playwright, Ladle, and `axe-core` physical witness dependencies
- `design_generate_kit`, `design_witness_kit`, and `handoff_seal_bundle`
- `cursor_cli` subprocess spawning and MCP `sampling/createMessage`
- Vite, React, Tailwind, or a standalone frontend directory

## Phase I follow-ups still open

These items were outside Phase 1.5 and remain noted for a later audit: `handoff_plane_compose` clock purity, `design_layout_lint` single-line `:root` edge case, mid-round failed-call token persistence in `orch_pipeline_run`, the missing temp-file cleanup assertion in the CSS timeout test, and four Phase I connector `.rg` type-name typos.

## Changing code

Follow RFC 2.1 Sec. 2.1: update the `.prg` census, then the `.rg`, then the `.trg`, then `impl/`, then `test/`. Rebuild the `.trg` SHA-256 digest and 12-key spans after editing any `impl/` file. Keep every `impl/` file pure ASCII, at most 800 lines, and free of `console.log` / `process.stdout.write`. Keep every `test/` file strictly plane-local. Never set `state = "AUTHORIZED"` or materialize `boundary/` from `A_draft`.
