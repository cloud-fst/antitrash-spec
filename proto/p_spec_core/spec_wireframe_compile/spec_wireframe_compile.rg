[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "spec_wireframe_compile.ts"
role = "DOMAIN_CORE"
site_id = "spec_wireframe_compile"
human_audit = "PENDING"

[identity.cka_binding]
domain = "spec"
aggregate = "wireframe"
action = "compile"

[[allowed_imports]]
target = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_spec_core"
reason = "Read-only inert declarations from ssot_axiom_schema."

[[allowed_imports]]
target = "impl/p_ssot/ssot_mcp_contract/ssot_mcp_contract.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_spec_core"
reason = "Read-only inert declarations from ssot_mcp_contract."

[[interfaces]]
symbol = "compileWireframe"
inputs = ["spec: LivingSpec", "diff: SpecDiff | null"]
outputs = ["string"]
intent = "Compile one self-contained grayscale HTML document."
requires = []
ensures = []
invariant = []

[algorithm]
strategy = "LINEAR_SCAN"
time_complexity = "O(n)"
space_complexity = "O(n)"

[memory_and_effects]
memory_policy = "HEAP_ALLOWED"
ownership_model = "VALUE_COPY"
global_state = "FORBIDDEN"
mutation = "LOCAL_EPHEMERAL"
ambient_io = []
banned_ast = ["SHARED_MUTABLE_GLOBAL", "AMBIENT_IO_CALL", "STDOUT_WRITE"]

[failure_mode]
mode = "CALLER_PRECONDITION"
error_domain = "ParsedLivingSpec"
