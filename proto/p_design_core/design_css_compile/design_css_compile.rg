[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "design_css_compile.ts"
role = "ADAPTER"
site_id = "design_css_compile"
human_audit = "PENDING"

[identity.cka_binding]
domain = "design"
aggregate = "css"
action = "compile"

[[allowed_imports]]
target = "impl/p_ssot/ssot_design_schema/ssot_design_schema.ts"
source_kind = "PLANE_SSOT_REF"
bond_id = "ssot_design_core"
reason = "Inert ThemeTokenSpec, LayoutGridSpec, CssBundleManifestSpec types."

[[allowed_imports]]
target = "impl/p_design_core/design_core_port/design_core_port.ts"
source_kind = "SAME_PLANE_PORT"
bond_id = "edge_design_css_compile_to_design_core_port"
reason = "Intra-plane use of design_core_port."

[[allowed_imports]]
target = "node:crypto"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "SHA-256 hashing of compiled CSS files."

[[allowed_imports]]
target = "node:fs"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Temp directory and compiled CSS file I/O."

[[allowed_imports]]
target = "node:os"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "OS temp directory resolution."

[[allowed_imports]]
target = "node:path"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Path joining."

[[allowed_imports]]
target = "node:url"
source_kind = "EXTERNAL"
bond_id = "NONE"
reason = "Resolve worker script path."

[[interfaces]]
symbol = "CssCompileError"
inputs = []
outputs = ["CssCompileError"]
intent = "Typed error for subprocess timeout, non-zero exit, or CSS post-lint violations."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "lintCompiledCss"
inputs = ["cssText: string"]
outputs = ["{ readonly hardcoded_colors: number; readonly cross_plane_imports: number }"]
intent = "Post-compile CSS gate verifying zero hardcoded hex colors outside variable declarations and zero cross-plane imports."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "compileCssBundle"
inputs = ["req: CssCompileRequest"]
outputs = ["Promise<CssCompileOutput>"]
intent = "Spawn isolated Style Dictionary worker with 15s SIGKILL guard, clean temp files in finally, and verify post-lint."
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
ambient_io = ["FILESYSTEM", "HOST_RUNTIME_STATE", "CLOCK_ENTROPY"]
banned_ast = ["SHARED_MUTABLE_GLOBAL", "STDOUT_WRITE"]

[failure_mode]
mode = "THROW_TYPED_ERROR"
error_domain = "CssCompileError"
