[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "ssot_rule_catalog.ts"
role = "PORT"
site_id = "ssot_rule_catalog"
human_audit = "PENDING"

[identity.cka_binding]
domain = "ssot"
aggregate = "rule"
action = "catalog"

[[allowed_imports]]
target = "impl/p_ssot/ssot_rule_catalog/ssot_rule_catalog.ts"
source_kind = "LOCAL_SITE"
bond_id = "NONE"
reason = "No cross-site import."

[[interfaces]]
symbol = "Axiom"
inputs = []
outputs = ["Axiom"]
intent = "Declaration Axiom of ssot_rule_catalog."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "RuleDescriptor"
inputs = []
outputs = ["RuleDescriptor"]
intent = "Declaration RuleDescriptor of ssot_rule_catalog."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "CORE_RULES"
inputs = []
outputs = ["CORE_RULES"]
intent = "Inert declaration CORE_RULES."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "CoreRuleId"
inputs = []
outputs = ["CoreRuleId"]
intent = "Declaration CoreRuleId of ssot_rule_catalog."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "DOMAIN_PACK_RULES"
inputs = []
outputs = ["DOMAIN_PACK_RULES"]
intent = "Inert declaration DOMAIN_PACK_RULES."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "DomainPackId"
inputs = []
outputs = ["DomainPackId"]
intent = "Declaration DomainPackId of ssot_rule_catalog."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "IamRuleId"
inputs = []
outputs = ["IamRuleId"]
intent = "Declaration IamRuleId of ssot_rule_catalog."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "DEFAULT_DOMAIN_PACKS"
inputs = []
outputs = ["DEFAULT_DOMAIN_PACKS"]
intent = "Declaration DEFAULT_DOMAIN_PACKS of ssot_rule_catalog."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "Violation"
inputs = []
outputs = ["Violation"]
intent = "Declaration Violation of ssot_rule_catalog."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "ValidationResult"
inputs = []
outputs = ["ValidationResult"]
intent = "Inert declaration ValidationResult."
requires = []
ensures = []
invariant = []

[algorithm]
strategy = "DECLARATIVE_DATA_ONLY"
time_complexity = "NOT_APPLICABLE"
space_complexity = "O(1)"

[memory_and_effects]
memory_policy = "NONE"
ownership_model = "SHARED_IMMUTABLE"
global_state = "FORBIDDEN"
mutation = "PURE"
ambient_io = []
banned_ast = ["SHARED_MUTABLE_GLOBAL", "STATIC_MUTABLE_STORAGE", "BEHAVIORAL_FUNCTION_BODY", "SINGLETON_REGISTRY", "AMBIENT_IO_CALL"]

[failure_mode]
mode = "NOEXCEPT_TOTAL"
error_domain = "NONE"
