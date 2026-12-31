---
name: craft-ui-theme-seam
description: "Project advisory skill (0 FATAL_ERR) for the shared SPA theme seam. Load when a todo is tagged [JIT: ui-theme] or when editing a console SPACE shell boot, theme facade, appearance menu, or p_admin_console/design/shared_theme_provider or p_tenant_console/design/shared_theme_provider. Do not load for unrelated planes or non-console SPACES. JIT alias: ui-theme."
---

# Craft UI theme seam

Modality: advisory. Emits 0 FATAL_ERR. Not a Cursor rule. Not a site role or contract key.

Yields to RFC 2.1 constitution and AUTHORIZED contracts.

## When this skill is open

```text
Open when:
  - todo tag contains ui-theme
  - editing this SPACE **/shell/*boot*
  - editing this SPACE **/design/*theme* or **/design/*appearance*
  - changing spaces/s_console/impl/p_admin_console/design/shared_theme_provider or spaces/s_console/impl/p_tenant_console/design/shared_theme_provider while repairing this SPACE boot bind

Do not open when:
  - working only in edge_*, directory, identity, substrate CI, or other non-console SPACES
  - contract-only census with no theme/boot touch
```

JIT alias: `ui-theme`. A todo tagged `[JIT: ui-theme]` or `[JIT: ... + ui-theme]` reads this file before acting.

## Sole interface

| Item | Lock |
|---|---|
| Realization | one `shared_theme_provider` per console plane under `spaces/s_console/impl/p_admin_console/design/shared_theme_provider/` and `spaces/s_console/impl/p_tenant_console/design/shared_theme_provider/` |
| storageKey | `vite-ui-theme` only |
| Product boot default | `dark` |
| SPACE site | Thin facade re-export only (`console_theme_provider` or `admin_theme_provider`) |
| Call origin | Every SPA shell boot MUST wrap `ThemeProvider` from the facade |

Plane law string (must appear on this SPACE top Domain plane `[domain_invariants].rules`):

```text
UI_THEME_SHARED_BOOT: every SPA shell boot MUST wrap the shared ThemeProvider; storageKey=vite-ui-theme; FORBIDDEN second ThemeProvider body inside one console plane or an unbound shell boot
```

## FORBIDDEN

- Second `ThemeProvider` implementation body under `spaces/s_console_*`
- Cross-SPACE import of the other console's theme facade
- storageKey other than `vite-ui-theme`
- Shipping this SPACE shell boot UI without ThemeProvider wrap
