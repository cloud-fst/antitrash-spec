---
name: craft-alcove-probe-planner
description: "Advisory craft skill (0 FATAL_ERR). Load when drafting or revising a plan that includes Alcove probes, external datasets, or chaos/scale tests; when executing an Alcove probe; or when a todo is tagged [JIT: alcove-probe]. Do not load for a contract-only census or an ordinary impl/ edit with no Alcove probe. Yields to RFC 2.1 constitution. JIT alias: alcove-probe."
---

Modality: advisory craft skill. This skill emits 0 FATAL_ERR. It does not add a contract key, a site role, an edge_kind, or a Layer 1 noun.
Yields to RFC 2.1 constitution (rg-01, rg-02, rg-03) and AUTHORIZED contracts. A conflict with ALCOVE isolation, BOUNDARY, or work-world independence is resolved in favor of the constitution.
Plan Reject in this skill rejects a Cursor plan artifact or an Alcove probe execution wave. It is not a compiler FATAL_ERR token.
JIT alias: alcove-probe.
Canonical path: .cursor/skills/craft-alcove-probe-planner/SKILL.md
Attachment of craft-plan-authoring: load this file when a plan or execution wave includes Alcove probes, external datasets, or chaos/scale tests.

# Skill Spec: `alcove-probe-planner`

- **Scope**: Any implementation plan or execution wave invoking Alcove dynamic probes, external datasets, or chaos/scale tests.
- **Enforcement**: Binary Gate (violation = Plan Reject / Execution Abort).
- **Style Law**: Closed tables and numeric bounds only. No prose heuristics.

---

## 1. Closed Tier Law (`T1` / `T2` / `T3`)

Every Alcove probe task MUST declare exactly one tier from `{T1, T2, T3}` and enforce all numeric bounds of that tier.

| Tier | Role | `wall_timeout_s` (Max) | `req_timeout_s` (Max) | `max_fail` (Hard Cap) | Concurrency | Allowed Dataset Scope | Execution Gate |
|---|---|---|---|---|---|---|---|
| **`T1`** | Inner-Loop Smoke & Debug | `<= 10` | `<= 2` | `1` (Fail-Fast) | `1` (Single-process) | Small deterministic sets or fixed-seed stratified sample (`<= 50` cases). Packed bulk archives FORBIDDEN. | Per micro-task / immediate debug |
| **`T2`** | Wave-Exit Conformance | `<= 180` | `<= 5` | `5` (Circuit-Break) | `<= 4` | Full deterministic pinned datasets for the bound Wave (streaming-only for archives). | Blocked until all `T1` probes in Wave pass `0` failures |
| **`T3`** | Chaos & Scale Load | `<= 60` per probe | `<= 10` | `1` (Fail-Fast) | Unbounded (explicitly declared) | High-concurrency, fault-injection, or `>= 10^4` node scale fixtures. | Isolated round; blocked until `T2` passes |

---

## 2. Mandatory Task Schema (6 Required Fields)

Every Alcove probe todo or checklist item in a plan MUST contain all 6 fields. Omission of any field is a Plan Reject.

```yaml
- id: "<wave>-<seq>-probe-<target>"
  tier: "T1 | T2 | T3"
  wall_timeout_s: <int>        # MUST satisfy Tier Law max
  req_timeout_s: <int>         # MUST satisfy Tier Law max
  max_fail: <int>              # MUST satisfy Tier Law cap
  dataset_pin: "<id@commit>"   # Pinned manifest ID or explicit chaos probe ID
  output_json: "alcove/<round_id>/logs/<probe>.json"
```

---

## 3. Hard Invariants

1. **CLI Flag Enforcement**: Every probe runner MUST implement `--tier {1,2,3}`, `--wall-timeout`, `--req-timeout`, and `--max-fail`.
2. **Streaming-Only Bulk Archives**: Archives exceeding `100` files or `10 MB` MUST be streamed one member at a time. Unpacking to disk or loading all members into RAM is illegal.
3. **Stdout Context Protection**: Probe stdout MUST emit summary counts and minimal counterexamples only (`<= 50` lines). Full traces and case breakdowns MUST write to `output_json`.
4. **Deterministic Sampling (`T1`)**: Any `T1` subset drawn from a bulk dataset MUST use a locked static list or a hardcoded PRNG seed recorded in `output_json`.
5. **Strict Tier Progression**: `T2` MUST NOT execute while any `T1` probe fails. `T3` MUST NOT execute inside an inner-loop coding task.
6. **Zero Repo Pollution**: External dataset bytes MUST reside outside the repository root (`${XDG_CACHE_HOME:-$HOME/.cache}/...`).

---

## 4. FORBIDDEN (Immediate Plan Reject Tripwires)

- **REJECT** if any Alcove probe task omits `tier`, `wall_timeout_s`, `req_timeout_s`, `max_fail`, `dataset_pin`, or `output_json`.
- **REJECT** if `T1` invokes a full bulk corpus or chaos/supernode probe.
- **REJECT** if `max_fail` is unset or `0` (unbounded failure logging).
- **REJECT** if `wall_timeout_s` is unset or exceeds the Tier Law maximum.
- **REJECT** if a plan mixes `T3` chaos/scale probes into `T1` inner-loop debugging tasks.
- **REJECT** if probe verification relies on prose claims instead of deterministic assertions against `output_json`.