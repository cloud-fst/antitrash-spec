---
name: alcove-ui-spec
description: Temporary pre-engineering UI/UX specification compiler (U0-U4) operating inside alcove/ui_spec_studio/. Unifies disjoint namespace definitions, RFC 2.1 isolation boundaries, autonomous workflow laws, CLI primitives, and canonical Input/Output schemas (CHROME_SPEC, BEHAVIOR_SPEC, TOKEN_SPEC, SANDBOX_WITNESS, SPEC_MANIFEST) prior to RFC 2.1 Stage 0-4 implementation.
---

# Alcove UI Spec Compiler (U0-U4)

## 1. Scope & Disjoint Namespace Definitions

This skill governs pre-engineering UI/UX specification compilation inside `alcove/ui_spec_studio/`. Its vocabulary is closed and strictly disjoint from RFC 2.1 product engineering namespaces (`Stage 0-4`, `C1-C4`, `L0-L3`, `T1-T3`, `@S_*`, `@P_*`).

* **Compilation Gates (`U0`-`U4`)**: Five ordered, fail-closed gates that transform ambiguous product intent and legacy discovery notes into deterministic, browser-witnessed UI specifications.

* **Closed Artifact Set**:

  1. `CHROME_SPEC`: Structural layout pattern and single-slot binding contract for global chrome controls.

  2. `BEHAVIOR_SPEC`: Statechart topology, rendered flow diagrams, action-guard matrix (5 core objects + `slot` + `control_id`), and sandbox-to-product component mapping.

  3. `TOKEN_SPEC`: Contrast-verified design tokens, deterministic CSS custom properties, and sanitized vector brand assets.

  4. `SANDBOX_WITNESS`: Real-browser accessibility audit, multi-viewport DOM geometry report, and rendered light/dark visual captures.

  5. `SPEC_MANIFEST`: Cryptographically hashed handoff bundle carrying component mappings and explicit `overrides_d0` precedence deltas.

## 2. Constitutional Axioms & Hard Boundaries (RFC 2.1 Hybrid)

All execution under this skill obeys six non-negotiable axioms:

* **A0 (Namespace Disjointness)**: `U0`-`U4` artifacts describe specification intent only. They never author, mutate, or substitute for RFC 2.1 contracts (`.prg`, `.rg`, `.trg`), product `impl/`, `test/`, or `boundary/` artifacts.

* **A1 (One-Way Isolation Wall)**: Every dependency, module resolution, temporary cache, and filesystem write is closed within `alcove/ui_spec_studio/`. Product spaces never import from the studio, and the studio never imports from product spaces. Transfer across the wall occurs strictly via downstream consumption of a `U4`-signed `SPEC_MANIFEST`.

* **A2 (Autonomous Compilation, Terminal Sign-Off)**: Agents execute `U0` through `U3` as a single uninterrupted pipeline. Mid-flight human prompting is prohibited. Human judgment is concentrated exclusively at `U4` over rendered witness evidence.

* **A3 (Single-Slot Chrome Invariance)**: Every global chrome control binds to exactly one declared layout slot derived from the base application shell pattern. Multi-slot duplication or undeclared slot placement is a structural gate failure.

* **A4 (Signed Precedence)**: Once signed at `U4`, a `SPEC_MANIFEST` supersedes legacy D0 discovery documents for every delta explicitly recorded in `overrides_d0`. Unrecorded divergences are invalid.

* **A5 (Fail-Closed Determinism & Runtime Closure)**:

  * All CLI invocations route through `alcove/ui_spec_studio/scripts/studio.sh` using the pinned studio runtime and cached headless Chromium (offline after initial install; browser auto-downloads disabled).

  * Every child process executes in an isolated process group with bounded timeouts and deterministic teardown.

  * Process exit semantics are closed: `0` = gate pass, `1` = invariant or verification failure, `2` = usage or environment error.

  * On runtime incompatibility with the pinned toolchain, halt, record evidence, and mark `BLOCKED` rather than mutating host toolchains or relaxing pins.

## 3. Workflow Law & Compilation Pipeline (`U0`-`U4`)

| Gate | Name | Required Input | CLI Primitives (`studio.sh`) | Fail-Closed Invariant Gate | Output Artifact |
| ----- | ----- | ----- | ----- | ----- | ----- |
| `U0` | Spatial Chrome | Base shell pattern + wave brief + D0 baseline | Schema declaration | Every unique global control maps to exactly one declared slot | `CHROME_SPEC` |
| `U1` | Behavior Topology | `CHROME_SPEC` + domain/ACTM rules | `flow:render`, `flow:verify` | Zero graph faults (`DEAD_END`, `TRAP_CYCLE`, `UNREACHABLE_STATE`, `MISSING_STATE`, `TRAVERSAL_LIMIT`, `UNSUPPORTED_PARALLEL`, `MATRIX_MISMATCH`, `SLOT_CONFLICT`); 5-object + `slot` + `control_id` matrix valid; 1:1 `component_map` valid | `BEHAVIOR_SPEC` |
| `U2` | Visual Math | Seed/palette baseline + source SVG | `tokens:gen`, `svg:optimize` | Text contrast >= 4.5, UI/ring >= 3.0; byte-identical ASCII CSS; valid `viewBox` with zero active scripts or external refs | `TOKEN_SPEC` |
| `U3` | Sandbox Witness | `U0` + `U1` + `U2` outputs | `ladle:build`, `a11y:audit`, `isolation:check`, `handoff:export` | Zero boundary leaks; WCAG 2.2 AA 0 violations; 0 horizontal overflow and 0 overlapping rects across `1280x720` and `1440x900` in both `light` and `dark`; candidate manifest hashed | `SANDBOX_WITNESS` + candidate `SPEC_MANIFEST` |
| `U4` | Human Sign-Off | `SANDBOX_WITNESS` + `overrides_d0` summary | `handoff:sign` (optional `ladle:serve`) | Explicit human `GO` on visual density and fidelity transitions manifest to `SIGNED`; `NO-GO` loops back to `U0`-`U3` with zero product-tree mutation | Signed `SPEC_MANIFEST` |

### Workflow Constraints

* **Downstream Handoff Contract**: Engineering waves (`RFC 2.1 Stage 0-4`) consume only `U4`-signed `SPEC_MANIFEST` bundles. Layout structure follows `CHROME_SPEC`, interactive states follow `BEHAVIOR_SPEC`, and sandbox primitives map to official product sites strictly through `component_map.json`.

* **Artifact Purity**: Exported handoff files must contain zero studio-path references (`alcove/`, `ui_spec_studio`) and ASCII-only bytes in code artifacts.

* **Honest Witnessing**: Prototype stories in `l4_sandbox/` must execute the same `machine.ts` verified at `U1`; `a11y:audit` must run against built sandbox DOM in real headless Chromium without disabling rules.

## 4. Canonical Input / Output Schemas

All JSON schemas are strict (`z.strictObject` semantics; undeclared keys fail validation).

### 4.1 `CHROME_SPEC` (`l2_flows/chrome_contract.json`)

```json
{
  "shell_pattern": "application-shell/sidebar-inset",
  "slots": {
    "<slot_id>": {
      "role": "string",
      "cardinality": "single | multi",
      "allowed_controls": ["<control_id>"]
    }
  },
  "unique_controls": ["<control_id>"]
}
```

* **Invariant**: Each `<control_id>` in `unique_controls` appears in the `allowed_controls` of exactly one `<slot_id>`.

### 4.2 `BEHAVIOR_SPEC` (`l2_flows/pages/<page_id>/`)

Required files: `flow.mmd` (compiled to `.svg` and `.png`), `machine.ts` (XState v5, flat or nested; parallel states fail-closed), `flow_spec.json`, `action_guard_matrix.json`, and `component_map.json`.

* **`flow_spec.json`**:

```json
{
  "required_states": ["<state_id>"],
  "rest_states": ["<state_id>"],
  "system_events": ["<event_type>"],
  "events": [{ "type": "<event_type>" }]
}
```

* **`action_guard_matrix.json`**:

```json
{
  "page": "<page_id>",
  "actions": [
    {
      "slot": "<slot_id>",
      "control_id": "<control_id | null>",
      "action": {
        "id": "string",
        "label": "string",
        "event": "string",
        "from_states": ["<state_id>"],
        "destructive": true
      },
      "visibility_guard": {
        "visible_when": "string",
        "enabled_when": "string",
        "capability": "string | null",
        "on_denied": "hide | disable",
        "disabled_reason": "string (required when on_denied == disable)"
      },
      "safety_prompt": {
        "kind": "none | confirm | typed_confirm",
        "reason": "string (when kind == none; forbidden if destructive == true)",
        "title": "string (when confirm | typed_confirm)",
        "body": "string (when confirm | typed_confirm)",
        "confirm_label": "string (when confirm | typed_confirm)",
        "cancel_label": "string (when confirm | typed_confirm)",
        "expected_text": "string (when typed_confirm)"
      },
      "failure_conflict": [
        {
          "kind": "error | conflict | forbidden | timeout | none_applicable",
          "message": "string",
          "recovery": "retry | reload | compare | stay | none"
        }
      ],
      "navigation_side_effect": {
        "to_state": "<state_id>",
        "route": "string | null",
        "side_effects": ["string"]
      }
    }
  ]
}
```

* **Invariants**: `failure_conflict` is non-empty; every `slot` exists in `CHROME_SPEC`; every non-null `control_id` is permitted in its declared `slot` and unique if listed in `unique_controls`; every non-system event in `machine.ts` has a matching matrix row; graph traversal bound is `limit: 1000`.

* **`component_map.json`**:

```json
{
  "page": "<page_id>",
  "mappings": [
    {
      "sandbox_component": "string",
      "target_site": "<rfc21_site_stem>",
      "notes": "string?"
    }
  ]
}
```

### 4.3 `TOKEN_SPEC` (`dist/tokens/` & `l5_brand/`)

* `theme.css`: ASCII, byte-deterministic across runs; contains `@custom-variant dark (&:is(.dark *));`, `@theme inline`, `:root`, `.dark`, and required semantic aliases.

* `tokens.json`: DTCG token tree emitted via Style Dictionary.

* `contrast_report.json`:

```json
{
  "seed": "#rrggbb",
  "passed": true,
  "pairs": [
    {
      "pair": "foreground/background",
      "theme": "light | dark",
      "ratio": 12.6,
      "threshold": 4.5,
      "passed": true
    }
  ]
}
```

* Optimized `*.svg`: Preserves `viewBox`, strips active scripts/event handlers/external refs, never overwrites source input.

### 4.4 `SANDBOX_WITNESS` (`logs/<page_id>/`)

* Rendered diagrams: `flow.svg`, `flow.png`.

* Viewport captures: `<theme>_<width>x<height>.png` for `light` and `dark` across `1280x720` and `1440x900`.

* `audit_report.json`:

```json
{
  "target": "<story_id>",
  "a11y": {
    "axe_version": "string",
    "tags": ["wcag2a", "wcag2aa", "wcag21a", "wcag21aa", "wcag22aa"],
    "violations": 0,
    "incomplete": 0,
    "passes": 0,
    "contrast": [{ "selector": "string", "ratio": 0.0, "threshold": 4.5 }]
  },
  "geometry": [
    {
      "viewport": "1280x720 | 1440x900",
      "theme": "light | dark",
      "horizontal_overflow": false,
      "overlapping_pairs": 0,
      "screenshot": "logs/<page_id>/<theme>_<viewport>.png"
    }
  ]
}
```

* **Invariant**: Exits `1` if `a11y.violations > 0`, any `horizontal_overflow == true`, or any `overlapping_pairs > 0`.

### 4.5 `SPEC_MANIFEST` (`handoff/<wave_id>/manifest.json`)

```json
{
  "wave_id": "<wave_id>",
  "status": "CANDIDATE | SIGNED",
  "reviewer": "string | null",
  "signed_at": "ISO-8601 | null",
  "artifacts": [
    {
      "path": "string",
      "role": "CHROME_SPEC | BEHAVIOR_SPEC | TOKEN_SPEC | SANDBOX_WITNESS",
      "sha256": "hex64"
    }
  ],
  "component_map": "component_map.json",
  "overrides_d0": [
    {
      "d0_ref": "string",
      "superseding_rule": "string",
      "reason": "string"
    }
  ]
}
```

* **Invariant**: `U3` emits `status: "CANDIDATE"` with `reviewer: null` and `signed_at: null`; only explicit `U4` human approval via `handoff:sign` transitions `status` to `"SIGNED"` with non-null `reviewer` and `signed_at`.

## 5. Studio CLI Primitive Contract (`scripts/studio.sh`)

| Command | Gate | Purpose |
| ----- | ----- | ----- |
| `flow:render <in.mmd> <out_dir>` | `U1` | Compile Mermaid diagram to `.svg` and `.png` via cached headless Chromium |
| `flow:verify <page_dir> [--out <file>]` | `U1` | Validate `CHROME_SPEC` slot uniqueness, XState graph completeness, 5-object + `slot` + `control_id` matrix, and `component_map.json` |
| `tokens:gen [--seed #rrggbb] [--out <dir>]` | `U2` | Generate WCAG-verified `tokens.json`, `contrast_report.json`, and deterministic `theme.css` |
| `svg:optimize <in.svg> <out.svg>` | `U2` | Sanitize and minify SVG while enforcing `viewBox` and script-free invariants |
| `ladle:build` | `U3` | Build isolated sandbox workbench with root-escape Vite guard |
| `a11y:audit --story <id> --page <page_id>` (or `--html <file>` for fixtures) | `U3` | Run WCAG 2.2 AA `axe-core` audit + `1280x720` & `1440x900` DOM geometry checks + light/dark screenshot capture into `logs/<page_id>/` |
| `isolation:check` | `U3` | Verify zero studio-boundary leaks, valid lock/symlinks, and zero RFC 2.1 contract files inside studio |
| `handoff:export <wave_id> <files...>` | `U3` | Assemble pure `CANDIDATE` `SPEC_MANIFEST` bundle with SHA-256 digests, `component_map`, and `overrides_d0` |
| `handoff:sign <wave_id> --reviewer <name>` | `U4` | Record explicit human `U4` `GO` by transitioning an existing `CANDIDATE` manifest to `SIGNED` with `reviewer` and `signed_at` |
| `ladle:serve` | `U4` | Optional local loopback preview (`127.0.0.1:61000`) for interactive human inspection |