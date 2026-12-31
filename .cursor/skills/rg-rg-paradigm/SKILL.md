---
name: rg-rg-paradigm
description: "RFC 2.1 Chapter 3.2 .rg paradigm skill. Load when minting, editing, or auditing any site or fractured micro-contract .rg file, algorithm/memory/failure budgets, human_audit tokens, or SSOT inert site contracts."
---

## Chapter 3.2 `.rg` paradigm

## Sec. 3.2.0 `.rg` human surface contract

### Principle

```text
.rg = surface contract: identity (role, cka_binding), imports, interfaces,
      algorithm budgets, memory/effects, failure channel
role and cka_binding MUST equal owning PLANE_PRG [[sites]] row (Sec. 1.2.2)
.rg MUST NOT record source line spans (spans: Sec. 3.3.0)
.trg has no state / human_audit; pair by rg_ref + site_id
state in {DRAFT, FRACTURE_VERIFY, AUTHORIZED}; writers: Part 2
```


### Limits

- Contract files use TOML v1.0. Strings use double quotes. File encoding is UTF-8.
- Contract syntax is TOML tables/keys only: no host-language surface keywords and no `@...` attributes as contract syntax.
- Paths are `repo_root_relative_path` (Sec. 3.1) and use `/`.
- Lawful disk shape: work site `proto/<rel>/<site>.rg` (micro `.rg` under `proto/<rel>/_topo_*/` when fractured; Sec. 1.2.2 / Sec. 1.2.6). Path fields use full `repo_root_relative_path` (example `proto/p_foo/foo_bar_baz/foo_bar_baz.rg`).
- Every Universal Core table below is mandatory on every `.rg`. No omitted Core table. No-NULL discipline: unused arrays are `[]`; unused strings are `"NONE"` or `"NOT_APPLICABLE"` as the field allows.
- `.rg` must not record source line spans (spans live in `.trg`, Sec. 3.3.0).
- Closed abstract axes in this chapter (including site `role` and memory/failure tokens) are Universal Core. Host or product nouns belong in plane vocabulary or non-normative examples.
- Part 1 Sec. 1.3.1 is the non-waivable Core principle; this chapter is the sole full `.rg` Core shape.

### Paradigm

#### `[identity]` (Universal Core)

Required keys:

- `schema_type`: must be `"RG"`.
- `state`: draft-facing `{DRAFT, FRACTURE_VERIFY, AUTHORIZED}` only.
- `law_rank`: non-negative integer; MUST be explicit (Sec. 1.1.0). New SITE files use `0` unless the project sets otherwise. Greater wins on the same mount node.
- `target_node`: character-for-character equal to the owning `PLANE_PRG` `[[sites]].impl_file` (and to `.trg` pairing via the site stem rules in Part 1 / Sec. 1.2.2).
- `role`: closed Universal Core enum in `{DOMAIN_CORE, PORT, ADAPTER}` (Sec. 1.2.7; distinct from Terms L1 `PORT` edge on `PLANE_PRG` `[[intra_plane_edges]]`). A `plane_law_pack` may forbid a subset; it MUST NOT add a fourth role or an inter-plane CONNECTOR (Sec. 1.1.3). Must equal the owning census `[[sites]].role` character-for-character; mismatch => `ERR_SITE_ROLE_CENSUS_MISMATCH`. Outside `{DOMAIN_CORE, PORT, ADAPTER}` (or forbidden by that plane's subset) => `ERR_TOPOLOGICAL_ADDRESSING_INVALID`.
- `site_id`: site directory stem, the same stem as `proto/<site>/`, equal to `domain_aggregate_action` from `cka_binding`.
- `human_audit`: see Sec. 3.2.3 (`PENDING` before authorization).
- `cka_binding`: nested table `[identity.cka_binding]` with `domain`, `aggregate`, and `action` (all lowercase segments; fracture / protocol stem = `domain + "_" + aggregate + "_" + action` per Sec. 1.2.6). Must equal the owning census `[[sites]].cka_binding` field-for-field; mismatch => `ERR_SITE_CKA_CENSUS_MISMATCH`. Optional `site_cka` alias, if present, MUST equal `domain.aggregate.action`. Stem is not derived from `impl_file` by case-folding. Sibling top-level `[cka_binding]` is forbidden.

#### `[[allowed_imports]]` (Universal Core)

Each row is mandatory with:

- `target`: allowed import path or module reference.
- `reason`: why this import is legal.
- `source_kind`: closed abstract set:
  - `"LOCAL_SITE"` -- same site.
  - `"SAME_PLANE_PORT"` -- cross-site inside one plane via a registered `PLANE_PRG` `[[intra_plane_edges]]` row (`edge_kind = "PORT"`), used for all lawful Sec. 1.1.1 cross-site role pairs (including `ADAPTER -> DOMAIN_CORE`).
  - `"CROSS_PLANE_CONNECTOR"` -- `Domain <-> Domain` behavioral/protocol exchange via a registered physical 1-to-1 Connector Plane (`SPACE_PRG [[plane_connectors]]`).
  - `"PLANE_SSOT_REF"` -- read-only binding to a registered SSOT PLANE via `SPACE_PRG [[plane_ssot_bindings]]` (Sec. 1.1.2a Case 2).
  - `"SPACE_SSOT_REF"` -- read-only binding to a registered SSOT SPACE via `SPACE_PRG [[space_ssot_bindings]]` (Sec. 1.1.2b Case 2).
  - `"PLANE_SNAPSHOT_REF"` -- read-only binding to a snapshot read SITE (`role == "ADAPTER"`) via `SPACE_PRG [[plane_snapshot_bindings]]` (Sec. 1.1.2a Case 3).
  - `"SPACE_SNAPSHOT_REF"` -- read-only binding to a snapshot read SITE (`role == "ADAPTER"`) via `SPACE_PRG [[space_snapshot_bindings]]` (Sec. 1.1.2b Case 3).
  - `"CROSS_SPACE_CONNECTOR"` -- Domain SPACE <-> Domain SPACE via registered CONNECTOR_SPACE (parent `SPACE_PRG [[space_connectors]]`, backed by `[[child_spaces]]` with `space_class = "CONNECTOR"`); CONNECTOR_SPACE sites: SSOT payload types opaque (no field ops).
  - `"SAME_PLANE_HOST_DATA"` -- compile-time intensional data sink binding (`Sec. 1.1.1(4)`) from an owning `role == "ADAPTER"` site (`DOMAIN_CORE` and `PORT` forbidden) to a `repo_root_relative_path` registered in the same plane's top `PLANE_PRG` `naming_law.host_manifests` belonging strictly to `impl.data.projected` (`impl.data.is_pure_inert(target) == true /\ impl.data.projection_degree(target) > 0`; `impl.data.atomic` payloads under `naming_law.atomic_asset_roots` MUST NOT use static data-sink binding per `Sec. 1.2.5(2)`), satisfying build-epoch co-versioning (Q1), closed-schema totality over a paired same-plane `PORT` site (Q2), and 1-to-1 single-owner encapsulation within the plane (Q3: at most one `ADAPTER` site per plane may bind a given `host_manifests` target; dynamic path interpolation globs forbidden; deferred chunk bindings introducing runtime retrieval effects MUST declare matching `ambient_io` tokens and `[failure_mode]`).
  - `"EXTERNAL"` -- third-party or language standard library.
- `bond_id`: `"NONE"` for `LOCAL_SITE` and `EXTERNAL`; the `edge_id` from `PLANE_PRG` `[[intra_plane_edges]]` (`SAME_PLANE_PORT`, and for `SAME_PLANE_HOST_DATA` where `bond_id` MUST cite the `[[intra_plane_edges]]` `edge_id` linking the `ADAPTER` to the same-plane closed schema `PORT` site governing Q2 algebraic totality); the `connector_id` from `SPACE_PRG` `[[plane_connectors]]` (`CROSS_PLANE_CONNECTOR`); the `binding_id` from `SPACE_PRG` `[[plane_ssot_bindings]]` (`PLANE_SSOT_REF`); the `binding_id` from `SPACE_PRG` `[[space_ssot_bindings]]` (`SPACE_SSOT_REF`); the `binding_id` from `SPACE_PRG` `[[plane_snapshot_bindings]]` (`PLANE_SNAPSHOT_REF`); the `binding_id` from `SPACE_PRG` `[[space_snapshot_bindings]]` (`SPACE_SNAPSHOT_REF`); or the `connector_id` from parent `SPACE_PRG` `[[space_connectors]]` (`CROSS_SPACE_CONNECTOR`). Whitelist alone is insufficient for cross-site, cross-plane, or static data-sink rows (`Sec. 1.1.1(4)` / `Sec. 1.1.2a`). Port and connector are not one role (`Sec. 1.1.3`).

#### `[[interfaces]]` (Universal Core row fields; Hoare Profile)

Each behavioral export row has Core fields:

- `symbol`: public exported symbol (or a single unit-level anchor `symbol == site_id` when `impl.ast.named_exports(site) == EMPTY`, Sec. 1.1.5). This is the only legal anchor for `.trg` `caller_symbol`.
- `inputs`: array of neutral parameter signatures; empty `[]` when none.
- `outputs`: array of return / out signatures.
- `intent`: domain intent string. `FRACTURE_VERIFY` must not add business intent beyond the parent contract.

Profile-selectable on each row (plane `rg_profile` may require them or allow empty):

- `requires`, `ensures`, `invariant` -- Hoare predicates. When the plane turns them off, use `[]`.

#### `[algorithm]` (Universal Core)

Required keys:

- `strategy`: closed Universal Core base set `{"DECLARATIVE_DATA_ONLY", "STRAIGHT_LINE_PROJECTION", "KEYED_LOOKUP", "LINEAR_SCAN", "BOUNDED_ITERATION", "GRAPH_TRAVERSAL", "DELEGATE_FORWARD"}` union any plane-specific tokens explicitly registered in the owning top `PLANE_PRG` `rg_vocabulary.extensions.strategy_tokens` (unregistered token => `ERR_UNREGISTERED_CONTRACT_SYNTAX`).
- `time_complexity`: declarative upper bound string (design budget; not silently proved Big-O).
- `space_complexity`: declarative auxiliary-space bound string.

Non-compute sites use `"DECLARATIVE_DATA_ONLY"` and `"NOT_APPLICABLE"` / `"O(1)"` as that `plane_law_pack` allows. Omitting the table is forbidden.

#### `[memory_and_effects]` (Universal Core)

Required keys and closed abstract axes:

```text
memory_policy: NONE | BORROWED_WORKSPACE | BOUNDED_DYNAMIC | HEAP_ALLOWED
ownership_model: VALUE_COPY | BORROW_VIEW_ONLY | EXCLUSIVE_MOVE | SHARED_IMMUTABLE
global_state: FORBIDDEN | READ_ONLY_CONST | SCOPED_SINGLETON_EXPLICIT
mutation: PURE | OUT_PARAM_ONLY | LOCAL_EPHEMERAL | OWNED_STATE_MUTATION
ambient_io: array (finite set) of closed AmbientEffectTokens drawn from:
            {FILESYSTEM, NETWORK, PROCESS_ENV, CLOCK_ENTROPY, HOST_RUNTIME_STATE}
            ([] denotes pure zero ambient effect; string "NONE" is FORBIDDEN;
             impl.effect.own_of(site) MUST be a subset of set(ambient_io), Sec. 1.1.2)
banned_ast: array of abstract ban-category tokens (may be [] only when that plane_law_pack allows)
```

Plane vocabulary may map host AST nodes onto `banned_ast` categories. It may tighten allowed axis values via `capability_whitelist.allowed_ambient_io`. It may not omit this table. It may not place host product nouns into the Universal Core closed sets.

#### `[failure_mode]` (Universal Core)

This table is the **interface failure channel**: how the caller observes failure at the boundary. It is not a dump of every business assert. Domain predicates belong in `intent` / Hoare. Missed index paths and similar budget breaches belong in `[algorithm]`.

Required keys:

- `mode`: closed set
  - `NOEXCEPT_TOTAL`
  - `RETURN_STATUS`
  - `THROW_TYPED_ERROR`
  - `CALLER_PRECONDITION`
  - `ABORT_FATAL`
- `error_domain`: status or error-domain name; `"NONE"` when unused.

A plane profile may forbid a subset of `mode`. It may not invent a value outside this set once registered into `Sigma_syntax`.

### Example shape (universal; non-normative)

```toml
[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "foo_bar_baz.ext"
role = "DOMAIN_CORE"
site_id = "foo_bar_baz"
human_audit = "PENDING"

[identity.cka_binding]
domain = "foo"
aggregate = "bar"
action = "baz"

[[allowed_imports]]
target = "impl/connectors/p_conn_foo_baz/foo_baz_wire/wire_shape.ext"
source_kind = "CROSS_PLANE_CONNECTOR"
bond_id = "@P_conn_foo_baz"
reason = "Consume wire protocol and DTO projection through the registered 1-to-1 Connector Plane."

[[allowed_imports]]
target = "impl/p_shared/shared_dto_record/record_shape.ext"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_foo_shared"
reason = "Read-only pure DTO type reference to the registered inert SSOT plane."

[[interfaces]]
symbol = "foo_bar_baz::apply"
inputs = ["record: RecordShape", "patch: RecordPatch"]
outputs = ["ApplyStatus"]
intent = "Apply a validated patch to one record shape without ambient I/O."
requires = []
ensures = []
invariant = []

[algorithm]
strategy = "KEYED_LOOKUP"
time_complexity = "O(log n)"
space_complexity = "O(1)"

[memory_and_effects]
memory_policy = "BORROWED_WORKSPACE"
ownership_model = "BORROW_VIEW_ONLY"
global_state = "FORBIDDEN"
mutation = "OUT_PARAM_ONLY"
ambient_io = []
banned_ast = ["SHARED_MUTABLE_GLOBAL", "AMBIENT_IO_CALL"]

[failure_mode]
mode = "RETURN_STATUS"
error_domain = "ApplyStatus"
```

### Delegation path

Extended strategy tokens, host AST maps for `banned_ast`, and plane-tightened axis subsets live in the top `PLANE_PRG` embedded `rg_vocabulary` table (Sec. 3.0.0 / Sec. 1.3.2). Predicate selection (Hoare / bounds / banned emphasis) lives under `rg_profile.predicates` on the same profile object in that `.prg`.

The embedded vocabulary table may add allowed strings and host-to-abstract maps. It must not add a Universal Core table or column. It must not weaken Sec. 3.2.4 when the plane is the registered SSOT plane. If the plane uses only base tokens, the embedded table still exists with empty extension lists.

## Sec. 3.2.1 Core algorithm and memory budgets (normative notes)

`[algorithm]` and `[memory_and_effects]` are Universal Core on every `.rg` (Sec. 3.2.0). They are not profile-optional tables.

`time_complexity` and `space_complexity` are declarative design budgets. They are not silently proved asymptotics. Prefer checkable `strategy` and `banned_ast` tokens (for example keyed lookup versus full scan).

## Sec. 3.2.2 Core failure mode (normative notes)

`[failure_mode]` is Universal Core on every `.rg` (Sec. 3.2.0). It is not profile-optional.

Closed `mode` set:

```text
NOEXCEPT_TOTAL | RETURN_STATUS | THROW_TYPED_ERROR | CALLER_PRECONDITION | ABORT_FATAL
```

```toml
[failure_mode]
mode = "RETURN_STATUS"
error_domain = "NONE"
```

## Sec. 3.2.3 human_audit token values

Sec. 1.3.1 requires the field `human_audit`. This clause defines lawful **values** only (who may set them: Part 2):

```text
state in {DRAFT, FRACTURE_VERIFY} => human_audit = PENDING
state == AUTHORIZED => human_audit carries the Tier 0 sign-off record
```

`PENDING` is not a signature.

## Sec. 3.2.4 SSOT Inert, Snapshot-Read & Pure-Connector `.rg` Bindings

SSOT, Snapshot Read, and `CONNECTOR_PLANE` admission and axioms: Sec. 1.1.2, Sec. 1.1.2e, Sec. 1.2.8.

### `.rg` bindings on SSOT sites (`plane_class == "SSOT"` or `space_class == "SSOT"`)

On every site inside an SSOT plane or SSOT space:

- `role = "PORT"`
- `global_state = "FORBIDDEN"`
- `algorithm.strategy = "DECLARATIVE_DATA_ONLY"`
- `mutation = "PURE"`
- `ambient_io = []`
- `failure_mode.mode = "NOEXCEPT_TOTAL"` and `error_domain = "NONE"`
- `banned_ast` MUST include the closed required inert base set:
  `["SHARED_MUTABLE_GLOBAL", "STATIC_MUTABLE_STORAGE", "BEHAVIORAL_FUNCTION_BODY", "SINGLETON_REGISTRY", "AMBIENT_IO_CALL"]`

### `.rg` bindings on Snapshot Read sites & `CONNECTOR_PLANE` sites

- **Snapshot Read site** (targeted by `[[plane_snapshot_bindings]]` or `[[space_snapshot_bindings]]`): `role = "ADAPTER"`, `mutation = "PURE"`, `ambient_io = []`, `global_state in {"READ_ONLY_CONST", "SCOPED_SINGLETON_EXPLICIT"}` (read-only view over a single-writer atomic snapshot slot), `algorithm.strategy = "STRAIGHT_LINE_PROJECTION"`.
- **`CONNECTOR_PLANE` site** (`plane_class == "CONNECTOR"`): `mutation = "PURE"`, `ambient_io = []`, `global_state = "FORBIDDEN"`.

### Vocabulary role (narrow)

The SSOT plane's embedded `rg_vocabulary` table (in that plane's top `PLANE_PRG`; Sec. 3.0.0) only maps host AST / syntax onto the abstract ban categories above. It does not invent a weaker SSOT, does not add Universal Core columns, and does not make the axiom language-specific in this RFC.
