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
plane_id = "@P_ssot"
cka = "ssot.types.plane"
prg_path = "proto/p_ssot/p_ssot.prg"
default_lang = "ts"
intent = "Inert shared declarations for specs, rules, invocation, skills, scenarios, design, runs, handoff, and MCP contracts"

[[planes]]
plane_id = "@P_spec_core"
cka = "spec.core.plane"
prg_path = "proto/p_spec_core/p_spec_core.prg"
default_lang = "ts"
intent = "Deterministic five-axiom judge, Living Spec store, diff, and wireframe compiler"

[[planes]]
plane_id = "@P_llm_gateway"
cka = "gateway.llm.plane"
prg_path = "proto/p_llm_gateway/p_llm_gateway.prg"
default_lang = "ts"
intent = "Unified stateless model gateway with role routing, budget, and trace"

[[planes]]
plane_id = "@P_orchestrator"
cka = "orch.loop.plane"
prg_path = "proto/p_orchestrator/p_orchestrator.prg"
default_lang = "ts"
intent = "Bounded five-stage adversarial convergence loop, round snapshots, and persistent run FSM"

[[planes]]
plane_id = "@P_design_core"
cka = "design.core.plane"
prg_path = "proto/p_design_core/p_design_core.prg"
default_lang = "ts"
intent = "Deterministic visual algebra (HCT/WCAG), Open Props layout linter, Style Dictionary CSS compiler, and design store"

[[planes]]
plane_id = "@P_handoff_gate"
cka = "handoff.gate.plane"
prg_path = "proto/p_handoff_gate/p_handoff_gate.prg"
default_lang = "ts"
intent = "Pure deterministic cross-track join verifier and handoff bundle store"

[[planes]]
plane_id = "@P_mcp_entry"
cka = "mcp.entry.plane"
prg_path = "proto/p_mcp_entry/p_mcp_entry.prg"
default_lang = "ts"
intent = "MCP stdio server and local grayscale preview server"

[[plane_connectors]]
connector_id = "@P_conn_mcp_entry_orchestrator"
from_plane = "@P_mcp_entry"
to_plane = "@P_orchestrator"
prg_path = "proto/connectors/p_conn_mcp_entry_orchestrator/p_conn_mcp_entry_orchestrator.prg"
default_lang = "ts"
intent = "1-to-1 connector from @P_mcp_entry to @P_orchestrator"

[[plane_connectors]]
connector_id = "@P_conn_mcp_entry_spec_core"
from_plane = "@P_mcp_entry"
to_plane = "@P_spec_core"
prg_path = "proto/connectors/p_conn_mcp_entry_spec_core/p_conn_mcp_entry_spec_core.prg"
default_lang = "ts"
intent = "1-to-1 connector from @P_mcp_entry to @P_spec_core"

[[plane_connectors]]
connector_id = "@P_conn_mcp_entry_design_core"
from_plane = "@P_mcp_entry"
to_plane = "@P_design_core"
prg_path = "proto/connectors/p_conn_mcp_entry_design_core/p_conn_mcp_entry_design_core.prg"
default_lang = "ts"
intent = "1-to-1 connector from @P_mcp_entry to @P_design_core"

[[plane_connectors]]
connector_id = "@P_conn_mcp_entry_handoff_gate"
from_plane = "@P_mcp_entry"
to_plane = "@P_handoff_gate"
prg_path = "proto/connectors/p_conn_mcp_entry_handoff_gate/p_conn_mcp_entry_handoff_gate.prg"
default_lang = "ts"
intent = "1-to-1 connector from @P_mcp_entry to @P_handoff_gate"

[[plane_connectors]]
connector_id = "@P_conn_orchestrator_spec_core"
from_plane = "@P_orchestrator"
to_plane = "@P_spec_core"
prg_path = "proto/connectors/p_conn_orchestrator_spec_core/p_conn_orchestrator_spec_core.prg"
default_lang = "ts"
intent = "1-to-1 connector from @P_orchestrator to @P_spec_core"

[[plane_connectors]]
connector_id = "@P_conn_orchestrator_llm_gateway"
from_plane = "@P_orchestrator"
to_plane = "@P_llm_gateway"
prg_path = "proto/connectors/p_conn_orchestrator_llm_gateway/p_conn_orchestrator_llm_gateway.prg"
default_lang = "ts"
intent = "1-to-1 connector from @P_orchestrator to @P_llm_gateway"

[[plane_connectors]]
connector_id = "@P_conn_design_core_spec_core"
from_plane = "@P_design_core"
to_plane = "@P_spec_core"
prg_path = "proto/connectors/p_conn_design_core_spec_core/p_conn_design_core_spec_core.prg"
default_lang = "ts"
intent = "1-to-1 connector from @P_design_core to @P_spec_core"

[[plane_connectors]]
connector_id = "@P_conn_handoff_gate_spec_core"
from_plane = "@P_handoff_gate"
to_plane = "@P_spec_core"
prg_path = "proto/connectors/p_conn_handoff_gate_spec_core/p_conn_handoff_gate_spec_core.prg"
default_lang = "ts"
intent = "1-to-1 connector from @P_handoff_gate to @P_spec_core"

[[plane_connectors]]
connector_id = "@P_conn_handoff_gate_design_core"
from_plane = "@P_handoff_gate"
to_plane = "@P_design_core"
prg_path = "proto/connectors/p_conn_handoff_gate_design_core/p_conn_handoff_gate_design_core.prg"
default_lang = "ts"
intent = "1-to-1 connector from @P_handoff_gate to @P_design_core"

[[plane_ssot_bindings]]
binding_id = "ssot_spec_core"
from_plane = "@P_spec_core"
to_ssot_plane = "@P_ssot"
intent = "read-only inert type reference from @P_spec_core to @P_ssot"

[[plane_ssot_bindings]]
binding_id = "ssot_llm_gateway"
from_plane = "@P_llm_gateway"
to_ssot_plane = "@P_ssot"
intent = "read-only inert type reference from @P_llm_gateway to @P_ssot"

[[plane_ssot_bindings]]
binding_id = "ssot_orchestrator"
from_plane = "@P_orchestrator"
to_ssot_plane = "@P_ssot"
intent = "read-only inert type reference from @P_orchestrator to @P_ssot"

[[plane_ssot_bindings]]
binding_id = "ssot_design_core"
from_plane = "@P_design_core"
to_ssot_plane = "@P_ssot"
intent = "read-only inert type reference from @P_design_core to @P_ssot"

[[plane_ssot_bindings]]
binding_id = "ssot_handoff_gate"
from_plane = "@P_handoff_gate"
to_ssot_plane = "@P_ssot"
intent = "read-only inert type reference from @P_handoff_gate to @P_ssot"

[[plane_ssot_bindings]]
binding_id = "ssot_mcp_entry"
from_plane = "@P_mcp_entry"
to_ssot_plane = "@P_ssot"
intent = "read-only inert type reference from @P_mcp_entry to @P_ssot"

[[plane_ssot_bindings]]
binding_id = "ssot_conn_mcp_orchestrator"
from_plane = "@P_conn_mcp_entry_orchestrator"
to_ssot_plane = "@P_ssot"
intent = "read-only inert type reference from @P_conn_mcp_entry_orchestrator to @P_ssot"

[[plane_ssot_bindings]]
binding_id = "ssot_conn_mcp_spec_core"
from_plane = "@P_conn_mcp_entry_spec_core"
to_ssot_plane = "@P_ssot"
intent = "read-only inert type reference from @P_conn_mcp_entry_spec_core to @P_ssot"

[[plane_ssot_bindings]]
binding_id = "ssot_conn_mcp_design_core"
from_plane = "@P_conn_mcp_entry_design_core"
to_ssot_plane = "@P_ssot"
intent = "read-only inert type reference from @P_conn_mcp_entry_design_core to @P_ssot"

[[plane_ssot_bindings]]
binding_id = "ssot_conn_mcp_handoff_gate"
from_plane = "@P_conn_mcp_entry_handoff_gate"
to_ssot_plane = "@P_ssot"
intent = "read-only inert type reference from @P_conn_mcp_entry_handoff_gate to @P_ssot"

[[plane_ssot_bindings]]
binding_id = "ssot_conn_orch_spec_core"
from_plane = "@P_conn_orchestrator_spec_core"
to_ssot_plane = "@P_ssot"
intent = "read-only inert type reference from @P_conn_orchestrator_spec_core to @P_ssot"

[[plane_ssot_bindings]]
binding_id = "ssot_conn_orch_gateway"
from_plane = "@P_conn_orchestrator_llm_gateway"
to_ssot_plane = "@P_ssot"
intent = "read-only inert type reference from @P_conn_orchestrator_llm_gateway to @P_ssot"

[[plane_ssot_bindings]]
binding_id = "ssot_conn_design_spec_core"
from_plane = "@P_conn_design_core_spec_core"
to_ssot_plane = "@P_ssot"
intent = "read-only inert type reference from @P_conn_design_core_spec_core to @P_ssot"

[[plane_ssot_bindings]]
binding_id = "ssot_conn_handoff_spec_core"
from_plane = "@P_conn_handoff_gate_spec_core"
to_ssot_plane = "@P_ssot"
intent = "read-only inert type reference from @P_conn_handoff_gate_spec_core to @P_ssot"

[[plane_ssot_bindings]]
binding_id = "ssot_conn_handoff_design_core"
from_plane = "@P_conn_handoff_gate_design_core"
to_ssot_plane = "@P_ssot"
intent = "read-only inert type reference from @P_conn_handoff_gate_design_core to @P_ssot"

[[root_entry_hubs]]
hub_id = "hub_root_readme"
root_path = "README.md"
hub_kind = "INERT_META"
target_roots = []
intent = "inert repository overview"

[[root_entry_hubs]]
hub_id = "hub_root_development"
root_path = "development.md"
hub_kind = "INERT_META"
target_roots = []
intent = "inert local development runbook"

[[root_entry_hubs]]
hub_id = "hub_root_gitignore"
root_path = ".gitignore"
hub_kind = "INERT_META"
target_roots = []
intent = "inert VCS ignore patterns"

[[root_entry_hubs]]
hub_id = "hub_root_bun_lock"
root_path = "bun.lock"
hub_kind = "INERT_META"
target_roots = []
intent = "inert bun lockfile"

[[root_entry_hubs]]
hub_id = "hub_root_tsconfig"
root_path = "tsconfig.json"
hub_kind = "INERT_META"
target_roots = []
intent = "TypeScript compiler settings"

[[root_entry_hubs]]
hub_id = "hub_root_bunfig"
root_path = "bunfig.toml"
hub_kind = "INERT_META"
target_roots = []
intent = "bun test runner settings"

[[root_entry_hubs]]
hub_id = "hub_root_env_example"
root_path = ".env.example"
hub_kind = "INERT_META"
target_roots = []
intent = "inert environment template without secrets"

[[root_entry_hubs]]
hub_id = "hub_root_package_json"
root_path = "package.json"
hub_kind = "WORK_ASSEMBLY"
target_roots = ["@P_ssot", "@P_spec_core", "@P_llm_gateway", "@P_orchestrator", "@P_design_core", "@P_handoff_gate", "@P_mcp_entry"]
intent = "bun dependency manifest and entry scripts"

[[boundary]]
boundary_id = "@B_root"
boundary_path = "boundary/"
intent = "reserved air-gapped verification companion of the antitrash-spec SPACE"
