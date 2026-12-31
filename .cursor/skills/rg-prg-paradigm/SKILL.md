---
name: rg-prg-paradigm
description: "RFC 2.1 Chapter 3.1 .prg paradigm skill. Load when minting, editing, or validating any .prg file (proto/root_space_bind.prg SPACE_PRG, Domain/Connector/SSOT top PLANE_PRG, or nested DDD [[subplanes]] PLANE_PRG)."
---

## Chapter 3.1 `.prg` paradigm

## Sec. 3.1 `.prg` fill paradigm

### Principle

```text
.prg = census and routing only
  no Hoare budgets, effect axes, or line spans
prg_kind in {SPACE_PRG, PLANE_PRG} (Sec. 1.2.1)
Sites are not .prg files
Actor timing: Part 2
```


### Limits

- Contract files use TOML v1.0. Double-quoted strings. UTF-8.
- Contract syntax is TOML tables/keys only: no host-language surface keywords and no `@...` attributes as contract syntax.
- No-NULL for required keys; unused strings `"NONE"`; unused arrays `[]`.
- `schema_version = "2.0"` in this tree.
- `prg_kind` outside `{SPACE_PRG, PLANE_PRG}` => `ERR_SPACE_SITE_PRG_KIND_MISMATCH` (frozen token).
- Normative examples use CS placeholders (`foo`, `bar`, `baz`, `@P_foo` / `p_foo`, `@P_conn_foo_baz` / `p_conn_foo_baz`, `@S_foo` / `s_foo`, `@S_conn_foo_baz` / `s_conn_foo_baz`, `@B_root` / `b_root`) only. Product path nouns are forbidden here.

Path rule (sole; applies to every path string in this framework's contracts, census, layout, and indexes):

```text
repo_root := this group / workspace root
space_root := repo_root for root SPACE; spaces/<space_dir>/ (<space_dir> matching ^s_(conn_)?[a-z0-9]+(_[a-z0-9]+)*$) for child SPACE
repo_root_relative_path := path relative to repo_root, using "/", no leading "/"
every path field => repo_root_relative_path
OS-absolute path => FORBIDDEN
site-local relative (e.g. "../...") => FORBIDDEN
impl_file and .rg target_node remain leaf basenames (not paths)
```

### Lawful disk homes & cardinality (see Sec. 1.1.2d, Sec. 1.2.2, Sec. 1.2.8, and Sec. 2.1)

Work contracts live under `<space_root>/proto/` over `fs.tracked_tree`. Work `<rel>` mirrors 1:1:1 to `<space_root>/impl/<rel>` and `<space_root>/test/<rel>`. `<space_root>/boundary/` is a mandatory reserved air-gapped verification companion decoupled from `A_draft` (normally absent on disk across all states; when materialized and launched via an air-gapped runner, hosts lifecycle stress/logic probes under `boundary/b_<probe_id>/` with zero `.prg`/`.rg`/`.trg` requirement and zero 1:1:1 trinity mirror). `<space_root>/alcove/` is an optional negative-space autonomous workspace for `A_draft` (requires zero `SPACE_PRG` registration, zero `.prg`/`.rg`/`.trg` contracts, and zero 1:1:1 mirror; organizes per-plan rounds under `alcove/<round_id>/`, each closing with `plan.md`, `result.md`, and `logs/`).

```text
SPACE_PRG (1 per SPACE, root and child alike):
  <space_root>/proto/root_space_bind.prg (cka_binding MUST equal "root.space.bind"); 0 (.rg,.trg) pairs directly at proto/ root.
PLANE_PRG (1 per Domain/SSOT Plane, Connector Plane, or nested DDD subplane dir under work proto/; filename MUST equal fs.stem(dir) + ".prg"):
  - Domain/SSOT top PLANE_PRG: <space_root>/proto/p_<id>/p_<id>.prg
  - Connector top PLANE_PRG:   <space_root>/proto/connectors/p_conn_<id>/p_conn_<id>.prg
  - Nested subplane PLANE_PRG: <parent_proto_dir>/<sub_dir>/<sub_dir>.prg (inherits law pack; zero sections 0-6 tables)
  (.rg,.trg) pairs in each dir == len([[sites]]).
_topo_* : 0 .prg; N (.rg,.trg) pairs 1:1 with fracture leaves under work proto/<rel>/_topo_*/.
boundary probe (normally absent): <space_root>/boundary/b_<probe_id>/** (air-gapped; decoupled from A_draft; not a .prg kind; no 1:1:1 mirror or .rg/.trg required).
alcove round (optional): <space_root>/alcove/<round_id>/** (A_draft negative-space workspace; zero SPACE_PRG table; not a .prg kind; no 1:1:1 mirror or .rg/.trg required).
```

### Paradigm -- `SPACE_PRG`

`SPACE_PRG` censuses scale-exclusive topology (Sec. 1.2.1 / Sec. 1.2.8):
- **Leaf SPACE** (`[[child_spaces]]` absent or `[]`): declares Plane-scale tables (`[[planes]]`, `[[plane_connectors]]`, optional `[[plane_ssot_bindings]]`, optional `[[plane_snapshot_bindings]]`); Branch-scale tables MUST be absent or `[]`.
- **Branch SPACE** (`[[child_spaces]]` non-empty): pure routing container; declares Branch-scale tables (`[[child_spaces]]`, `[[space_connectors]]`, optional `[[space_ssot_bindings]]`, optional `[[space_snapshot_bindings]]`); Plane-scale tables MUST be absent or `[]`.
- **Both scales**: optional `[[root_entry_hubs]]` and mandatory `[[boundary]]` (cardinality = 1). `SPACE_PRG` MUST NOT declare `[layout]`, Sites, or PORT edges.

`[identity]` required:

- `schema_version = "2.0"`
- `schema_type = "PRG"`
- `prg_kind = "SPACE_PRG"`
- `law_rank` -- non-negative integer; MUST be explicit (Sec. 1.1.0); greater wins on same mount
- `state` -- draft-facing `{DRAFT, FRACTURE_VERIFY, AUTHORIZED}` (who may set: Part 2)
- `human_audit` -- `PENDING` or Tier 0 record (Sec. 3.2.3)
- `cka_binding` table: `domain = "root"`, `aggregate = "space"`, `action = "bind"` (`root.space.bind` for EVERY `SPACE_PRG`, both repo root and every child SPACE `spaces/<space_dir>/proto/root_space_bind.prg`); optional `cka_id` MUST equal `"root.space.bind"`

`[[planes]]` (Leaf SPACE only -- including inside a `CONNECTOR_SPACE`, whose internal transport planes register here as component planes with `@P_<id>` / `p_<id>` and `plane_class in {"DOMAIN", "SSOT"}`) required columns:

- `plane_id` -- matches `^@P_(?!conn_)[a-z0-9]+(_[a-z0-9]+)*$` (`@P_conn_*` is strictly forbidden in `[[planes]]`; directory stem under `proto/` / `impl/` / `test/` MUST match `^p_(?!conn_)[a-z0-9]+(_[a-z0-9]+)*$`, Sec. 1.2.8)
- `cka` -- top `PLANE_PRG` logical 3-segment anchor (`domain.aggregate.action`)
- `prg_path` -- `repo_root_relative_path` `<space_root>/proto/p_<id>/p_<id>.prg` of the top `PLANE_PRG` (carries sections 0-6; Sec. 3.0.0)
- `default_lang` -- language tag for that plane
- `intent` -- short routing intent

`[[plane_connectors]]` (Leaf SPACE only) required columns (physical 1-to-1 Connector Planes `H_conn(i<->j)` for `Domain <-> Domain`, Sec. 1.1.2a Case 1):

- `connector_id` -- matches `^@P_conn_[a-z0-9]+(_[a-z0-9]+)*$` (directory stem under `<space_root>/proto/connectors/` MUST match `^p_conn_[a-z0-9]+(_[a-z0-9]+)*$`, Sec. 1.2.8)
- `from_plane` -- registered Domain `@P_<id>` in `[[planes]]`
- `to_plane` -- distinct registered Domain `@P_<id>` in `[[planes]]`
- `prg_path` -- `repo_root_relative_path` under `<space_root>/proto/connectors/p_conn_<id>/` of the Connector `PLANE_PRG` (carries sections 0-6)
- `default_lang` -- language tag for that connector plane
- `intent` -- short 1-to-1 projection/mediation intent

`[[plane_ssot_bindings]]` (Leaf SPACE only; optional, `[]` or omitted when no SSOT plane) required columns per row (Sec. 1.1.2a Case 2; zero physical Connector Plane directory or `PLANE_PRG`):

- `binding_id` -- unique edge identifier cited as `.rg` / `.trg` `bond_id`
- `from_plane` -- consuming Domain or Connector plane (`@P_<id>` or `@P_conn_<id>`, `plane_class in {"DOMAIN", "CONNECTOR"}`; SSOT plane forbidden)
- `to_ssot_plane` -- target plane registered in `[[planes]]` whose `PLANE_PRG` has `plane_class = "SSOT"`
- `intent` -- short read-only type-reference intent

`[[plane_snapshot_bindings]]` (Leaf SPACE only; optional, `[]` or omitted when unused) required columns per row (Sec. 1.1.2a Case 3):

- `binding_id` -- unique edge identifier cited as `.rg` / `.trg` `bond_id`
- `from_plane` -- consuming Domain or Connector plane (`@P_<id>` or `@P_conn_<id>`, `plane_class in {"DOMAIN", "CONNECTOR"}`); `"*"` forbidden
- `to_snapshot_site` -- `repo_root_relative_path` to the target snapshot read SITE `.rg` (`rg_file` of a registered `role = "ADAPTER"` site in a registered Domain Plane satisfying Snapshot Read Axiom, Sec. 1.1.2)
- `intent` -- short read-only snapshot intent

`[[child_spaces]]` (Branch SPACE only; absent or `[]` => Leaf) required columns per row:

- `space_id` -- matches `^@S_[a-z0-9]+(_[a-z0-9]+)*$` for `space_class in {"DOMAIN", "SSOT"}` (directory stem `s_*`), or `^@S_conn_[a-z0-9]+(_[a-z0-9]+)*$` for `space_class == "CONNECTOR"` (directory stem `s_conn_*`; Sec. 1.2.8)
- `space_class` -- closed enum `"DOMAIN" | "CONNECTOR" | "SSOT"`
- `space_path` -- `repo_root_relative_path` (`spaces/s_<id>/` or `spaces/s_conn_<id>/`)
- `prg_path` -- `repo_root_relative_path` to that child `SPACE_PRG` (`spaces/<space_dir>/proto/root_space_bind.prg`)
- `intent` -- short routing intent

`[[space_connectors]]` (Branch SPACE only; 1:1 bijection with `[[child_spaces]]` rows having `space_class == "CONNECTOR"`, Sec. 1.1.2b Case 1 / Sec. 1.2.8) required columns per row:

- `connector_id` -- matches `^@S_conn_[a-z0-9]+(_[a-z0-9]+)*$`; MUST equal `space_id` of the paired `space_class = "CONNECTOR"` row in `[[child_spaces]]` (1:1 bijection; cited as `.rg` / `.trg` `bond_id`)
- `from_space` -- registered Domain `@S_<id>` in `[[child_spaces]]` (`space_class == "DOMAIN"`)
- `to_space` -- distinct registered Domain `@S_<id>` in `[[child_spaces]]` (`space_class == "DOMAIN"`)
- `intent` -- short 1-to-1 cross-SPACE transport mediation intent

`[[space_ssot_bindings]]` (Branch SPACE only; optional, `[]` or omitted when no SSOT SPACE) required columns per row (Sec. 1.1.2b Case 2):

- `binding_id` -- unique edge identifier cited as `.rg` / `.trg` `bond_id`
- `from_space` -- consuming `@S_<id>` or `@S_conn_<id>` in `[[child_spaces]]` (`space_class in {"DOMAIN", "CONNECTOR"}`)
- `to_ssot_space` -- target `@S_<id>` registered in parent `[[child_spaces]]` with `space_class = "SSOT"`
- `intent` -- short read-only type-reference intent

`[[space_snapshot_bindings]]` (Branch SPACE only; optional, `[]` or omitted when unused) required columns per row (Sec. 1.1.2b Case 3; in-process / static read-only projection only):

- `binding_id` -- unique edge identifier cited as `.rg` / `.trg` `bond_id`
- `from_space` -- consuming `@S_<id>` or `@S_conn_<id>` in `[[child_spaces]]` (`space_class in {"DOMAIN", "CONNECTOR"}`); `"*"` forbidden
- `to_snapshot_site` -- `repo_root_relative_path` to the target snapshot read SITE `.rg` (`rg_file` of a registered `role = "ADAPTER"` site inside a registered child Domain SPACE satisfying Snapshot Read Axiom, Sec. 1.1.2)
- `intent` -- short read-only snapshot intent

`[[root_entry_hubs]]` (optional; `[]` or omitted when no space-root entrypoints) required columns per row (fractal per `<space_root>/`, classified strictly by the Global Orthogonal Partition in Terms with universal precondition `fs.in_degree_work(hub) == 0`; binds to scale-aligned `target_roots`, never to internal `SITE` CKAs; MUST NOT register `alcove/`, which is an independent top-level partition; Sec. 1.2.2):

- `hub_id` -- unique hub identifier
- `root_path` -- tracked `repo_root_relative_path` at owning `<space_root>/` (single file for `WORK_ASSEMBLY` or `ROOT_ORCHESTRATOR`; single file or trailing-slash static directory prefix for `INERT_META`; MUST NOT point to `alcove/` or `boundary/`. Non-normative examples only: `"CMakeLists.txt"`, `"pyproject.toml"`, `"package.json"`, `"compose.yml"` for `WORK_ASSEMBLY`; `".github/workflows/ci.yml"` for `ROOT_ORCHESTRATOR`; `".gitignore"`, `"uv.lock"`, `"README.md"`, `"docs/"` for `INERT_META`)
- `hub_kind` -- closed enum `"INERT_META" | "WORK_ASSEMBLY" | "ROOT_ORCHESTRATOR"`
- `target_roots` -- TOML array of registered target IDs:
  - `"INERT_META"`: `[]` (MUST satisfy `impl.data.is_pure_inert(hub) == true /\ fs.in_degree_work(hub) == 0 /\ fs.runtime_reachable(hub) == false`; zero evaluation/assembly semantics and zero runtime artifact inclusion)
  - `"WORK_ASSEMBLY"`: non-empty array of registered Work IDs (`@P_<id>` in `[[planes]]` when Leaf; `@S_<id>` in `[[child_spaces]]` when Branch); MUST satisfy `impl.is_straight_line_assembly(hub) == true` (compile/link/package-epoch assembly only; imperative `CC <= 1 /\ mutable_state == 0`; declarative zero conditional predicates/selectors and zero local evaluation bodies (pure static link-edge declarations targeting registered roots permitted) => `ERR_HUB_AST_VIOLATION`); MUST NOT reference, mount, or package any `@B_<id>`, `boundary/`, `alcove/`, or `ROOT_ORCHESTRATOR` path
  - `"ROOT_ORCHESTRATOR"`: non-empty array of registered Work IDs and/or `@B_<id>` (sole hub kind permitted to invoke both Work verification and owning `@B_<id>` boundary probes; MUST satisfy `fs.runtime_reachable(hub) == false` and MUST NOT depend on `alcove/`)
- `intent` -- short delegation, assembly, orchestration, or metadata intent

`[[boundary]]` (mandatory; cardinality = 1) required columns:

- `boundary_id` -- matches `^@B_[a-z0-9]+(_[a-z0-9]+)*$` (air-gapped probe directories under `<space_root>/boundary/` match `^b_[a-z0-9]+(_[a-z0-9]+)*$` when materialized, Sec. 1.2.8)
- `boundary_path` -- `repo_root_relative_path` to the reserved air-gapped companion root (`"boundary/"` for root SPACE; `"spaces/<space_dir>/boundary/"` for child SPACE; normally absent on disk and decoupled from `A_draft`)
- `intent` -- short air-gapped lifecycle stress/logic verification intent

Abstract Leaf `SPACE_PRG` example (CS placeholders only; Leaf shape without `[[child_spaces]]`):

```toml
[identity]
schema_version = "2.0"
schema_type = "PRG"
prg_kind = "SPACE_PRG"
law_rank = 100
state = "DRAFT"
human_audit = "PENDING"

[identity.cka_binding]
domain = "root"
aggregate = "space"
action = "bind"

[[planes]]
plane_id = "@P_foo"
cka = "foo.pkg.entry"
prg_path = "proto/p_foo/p_foo.prg"
default_lang = "cpp"
intent = "orthogonal domain plane foo"

[[planes]]
plane_id = "@P_baz"
cka = "baz.pkg.entry"
prg_path = "proto/p_baz/p_baz.prg"
default_lang = "cpp"
intent = "orthogonal domain plane baz"

[[planes]]
plane_id = "@P_shared"
cka = "shared.dto.catalog"
prg_path = "proto/p_shared/p_shared.prg"
default_lang = "cpp"
intent = "inert SSOT plane owning shared first-order immutable declarations"

[[planes]]
plane_id = "@P_build"
cka = "build.pipe.entry"
prg_path = "proto/p_build/p_build.prg"
default_lang = "cmake"
intent = "build and CI orchestration plane"

[[plane_connectors]]
connector_id = "@P_conn_foo_baz"
from_plane = "@P_foo"
to_plane = "@P_baz"
prg_path = "proto/connectors/p_conn_foo_baz/p_conn_foo_baz.prg"
default_lang = "cpp"
intent = "1-to-1 connector plane mediating protocol and DTO projection between @P_foo and @P_baz"

[[plane_ssot_bindings]]
binding_id = "ssot_foo_shared"
from_plane = "@P_foo"
to_ssot_plane = "@P_shared"
intent = "read-only inert type reference from @P_foo to @P_shared"

[[plane_snapshot_bindings]]
binding_id = "snap_baz_reads_foo"
from_plane = "@P_baz"
to_snapshot_site = "proto/p_foo/foo_snap_read/foo_snap_read.rg"
intent = "constrained 1-to-N read-only snapshot projection from @P_baz to @P_foo snapshot port"

[[root_entry_hubs]]
hub_id = "hub_root_build"
root_path = "CMakeLists.txt"
hub_kind = "WORK_ASSEMBLY"
target_roots = ["@P_build"]
intent = "thin root build trampoline delegating 1-way into impl/p_build/"

[[root_entry_hubs]]
hub_id = "hub_root_gitignore"
root_path = ".gitignore"
hub_kind = "INERT_META"
target_roots = []
intent = "inert VCS ignore patterns"

[[boundary]]
boundary_id = "@B_root"
boundary_path = "boundary/"
intent = "hard-acceptance companion of this SPACE"
```

Abstract Branch `SPACE_PRG` example (pure routing container; Plane-scale tables omitted):

```toml
[identity]
schema_version = "2.0"
schema_type = "PRG"
prg_kind = "SPACE_PRG"
law_rank = 100
state = "DRAFT"
human_audit = "PENDING"

[identity.cka_binding]
domain = "root"
aggregate = "space"
action = "bind"

[[child_spaces]]
space_id = "@S_foo"
space_class = "DOMAIN"
space_path = "spaces/s_foo/"
prg_path = "spaces/s_foo/proto/root_space_bind.prg"
intent = "child domain space foo"

[[child_spaces]]
space_id = "@S_baz"
space_class = "DOMAIN"
space_path = "spaces/s_baz/"
prg_path = "spaces/s_baz/proto/root_space_bind.prg"
intent = "child domain space baz"

[[child_spaces]]
space_id = "@S_shared"
space_class = "SSOT"
space_path = "spaces/s_shared/"
prg_path = "spaces/s_shared/proto/root_space_bind.prg"
intent = "branch-level inert SSOT space"

[[child_spaces]]
space_id = "@S_conn_foo_baz"
space_class = "CONNECTOR"
space_path = "spaces/s_conn_foo_baz/"
prg_path = "spaces/s_conn_foo_baz/proto/root_space_bind.prg"
intent = "1-to-1 connector space between @S_foo and @S_baz"

[[space_connectors]]
connector_id = "@S_conn_foo_baz"
from_space = "@S_foo"
to_space = "@S_baz"
intent = "1-to-1 cross-space transport bridge paired with @S_conn_foo_baz"

[[space_ssot_bindings]]
binding_id = "ssot_space_foo_shared"
from_space = "@S_foo"
to_ssot_space = "@S_shared"
intent = "read-only branch-level SSOT binding from @S_foo to @S_shared"

[[root_entry_hubs]]
hub_id = "hub_branch_workspace"
root_path = "Makefile"
hub_kind = "WORK_ASSEMBLY"
target_roots = ["@S_foo", "@S_baz"]
intent = "thin root assembly delegating 1-way into child work spaces"

[[root_entry_hubs]]
hub_id = "hub_branch_ci"
root_path = ".github/workflows/ci.yml"
hub_kind = "ROOT_ORCHESTRATOR"
target_roots = ["@S_foo", "@B_branch_root"]
intent = "root CI orchestrator invoking work tests and root boundary probes"

[[boundary]]
boundary_id = "@B_branch_root"
boundary_path = "boundary/"
intent = "hard-acceptance companion of the branch root SPACE"
```

### Paradigm -- `PLANE_PRG` (Domain, SSOT, Connector, or nested DDD subplane region)

`[identity]` required:

- `schema_version = "2.0"`
- `schema_type = "PRG"`
- `prg_kind = "PLANE_PRG"`
- `plane_class` -- closed enum `"DOMAIN" | "CONNECTOR" | "SSOT"` (`"CONNECTOR"` is lawful ONLY on a binary `CONNECTOR_PLANE` registered in `[[plane_connectors]]`; internal planes of a `CONNECTOR_SPACE` use `"DOMAIN"` or `"SSOT"`)
- `law_rank` -- non-negative integer; MUST be explicit (Sec. 1.1.0)
- `plane_id` -- matches owning `SPACE_PRG` `[[planes]].plane_id` (`@P_<id>`) for Domain/SSOT Planes, or `[[plane_connectors]].connector_id` (`@P_conn_<id>`) for a Connector Plane (never double-prefixed)
- `state`, `human_audit`
- region `cka_binding` (`domain` / `aggregate` / `action` logical anchor; `.prg` filename MUST equal `fs.stem(proto_dir) + ".prg"`); optional `cka_id` MUST equal `domain.aggregate.action`
- `parent_cka` -- `"NONE"` at the plane root (carries `plane_law_pack` sections 0-6); otherwise the parent region's `cka` (MUST NOT carry sections 0-6)

`[layout]` required (each value is `repo_root_relative_path` mirroring `<rel>` across `proto/`, `impl/`, `test/`):

- `proto_dir`, `impl_dir`, `test_dir`

`[[subplanes]]` (may be `[]`; arbitrary DDD nesting depth allowed):

- child region `cka`, `prg_path` (`<proto_dir>/<sub_dir>/<sub_dir>.prg` under `proto/`), `intent`

`[[sites]]` required columns per row:

- `cka_binding` (`domain`, `aggregate`, `action`); optional `site_cka` alias MUST equal `domain.aggregate.action`
- `role` -- closed enum in `{DOMAIN_CORE, PORT, ADAPTER}` (Sec. 1.2.7; not Terms L1 edge geometry). A `plane_law_pack` may forbid a subset; it MUST NOT add a fourth role or an inter-plane CONNECTOR (Sec. 1.1.3).
- `impl_file`
- `interface_file` or `"NONE"`
- `rg_file`, `trg_file` -- each `repo_root_relative_path` under `proto/`
- `topo_subdir` or `"NONE"`
- `intent`

Protocol / site stem for the row is `domain + "_" + aggregate + "_" + action` (Sec. 1.2.6). It is not derived from `impl_file` by case-folding.

`[[intra_plane_edges]]` required columns:

- `edge_id`
- `edge_kind = "PORT"` (sole lawful intra-plane edge kind for all Sec. 1.1.1 cross-site pairs, regardless of endpoint `role`; `ADAPTER` is a site `role`, not an edge kind)
- `from_cka`, `to_cka`
- `intent`

Never `connector_*` keys on `PLANE_PRG`.

Abstract nested example (same `plane_id` `@P_foo` at `p_foo/`; `bar/` = nested DDD subplane under `@P_foo`):

```toml
[identity]
schema_version = "2.0"
schema_type = "PRG"
prg_kind = "PLANE_PRG"
plane_class = "DOMAIN"
law_rank = 10
plane_id = "@P_foo"
state = "DRAFT"
human_audit = "PENDING"
parent_cka = "NONE"

[identity.cka_binding]
domain = "foo"
aggregate = "pkg"
action = "entry"

[layout]
proto_dir = "proto/p_foo"
impl_dir = "impl/p_foo"
test_dir = "test/p_foo"

[[subplanes]]
cka = "foo.bar.region"
prg_path = "proto/p_foo/bar/bar.prg"
intent = "nested DDD subplane under @P_foo"

[[sites]]
role = "DOMAIN_CORE"
impl_file = "foo_bar_baz.ext"
interface_file = "NONE"
rg_file = "proto/p_foo/foo_bar_baz/foo_bar_baz.rg"
trg_file = "proto/p_foo/foo_bar_baz/foo_bar_baz.trg"
topo_subdir = "NONE"
intent = "core record define"

[sites.cka_binding]
domain = "foo"
aggregate = "bar"
action = "baz"

[[intra_plane_edges]]
edge_id = "edge_foo_bar_baz_to_gate"
edge_kind = "PORT"
from_cka = "foo.bar.baz"
to_cka = "foo.gate.expose"
intent = "intra-plane port only"
```

Child region `PLANE_PRG` repeats the same columns with `parent_cka = "foo.pkg.entry"`, layout under `proto/p_foo/bar` / `impl/p_foo/bar` / `test/p_foo/bar`, and its own `[[sites]]` / `[[intra_plane_edges]]` (and further nested `[[subplanes]]` if needed).

### Delegation

`plane_law_pack` (required sections 0-6 on the top `PLANE_PRG`) may forbid a subset of `{DOMAIN_CORE, PORT, ADAPTER}` and tighten naming. It must not add a fourth site role, add a second intra-plane `edge_kind`, add a third `.prg` kind, place connectors on `PLANE_PRG`, or mint per-site `.prg` files. Every top `PLANE_PRG` (`[[planes]].prg_path` and `[[plane_connectors]].prg_path`) MUST cover sections 0-6 (Sec. 3.0.0).
