[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "design_css_worker.ts"
role = "ADAPTER"
site_id = "design_css_worker"
human_audit = "PENDING"

[identity.cka_binding]
domain = "design"
aggregate = "css"
action = "worker"

[[allowed_imports]]
target = "node:fs"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Read temp input JSON and write compiled CSS files."

[[allowed_imports]]
target = "node:path"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Resolve output directory."

[[allowed_imports]]
target = "style-dictionary"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Compile W3C design tokens into CSS custom properties."

[[interfaces]]
symbol = "runCssWorker"
inputs = ["inputPath: string"]
outputs = ["Promise<void>"]
intent = "Run Style Dictionary inside an isolated subprocess against an input descriptor JSON."
requires = []
ensures = []
invariant = []

[algorithm]
strategy = "STRAIGHT_LINE_PROJECTION"
time_complexity = "O(n)"
space_complexity = "O(n)"

[memory_and_effects]
memory_policy = "HEAP_ALLOWED"
ownership_model = "VALUE_COPY"
global_state = "FORBIDDEN"
mutation = "LOCAL_EPHEMERAL"
ambient_io = ["FILESYSTEM"]
banned_ast = ["SHARED_MUTABLE_GLOBAL", "STDOUT_WRITE"]

[failure_mode]
mode = "THROW_TYPED_ERROR"
error_domain = "Error"
