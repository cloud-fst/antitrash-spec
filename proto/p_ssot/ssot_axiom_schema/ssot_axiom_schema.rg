[identity]
schema_type = "RG"
state = "DRAFT"
law_rank = 0
target_node = "ssot_axiom_schema.ts"
role = "PORT"
site_id = "ssot_axiom_schema"
human_audit = "PENDING"

[identity.cka_binding]
domain = "ssot"
aggregate = "axiom"
action = "schema"

[[allowed_imports]]
target = "impl/p_ssot/ssot_axiom_schema/ssot_axiom_schema.ts"
source_kind = "LOCAL_SITE"
bond_id = "NONE"
reason = "No cross-site import."

[[interfaces]]
symbol = "JsonValue"
inputs = []
outputs = ["JsonValue"]
intent = "Inert declaration JsonValue."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "ZONE_COMPONENTS"
inputs = []
outputs = ["ZONE_COMPONENTS"]
intent = "Declaration ZONE_COMPONENTS of ssot_axiom_schema."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "ZoneComponent"
inputs = []
outputs = ["ZoneComponent"]
intent = "Declaration ZoneComponent of ssot_axiom_schema."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "ELEMENT_KINDS"
inputs = []
outputs = ["ELEMENT_KINDS"]
intent = "Declaration ELEMENT_KINDS of ssot_axiom_schema."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "ElementKind"
inputs = []
outputs = ["ElementKind"]
intent = "Declaration ElementKind of ssot_axiom_schema."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "DISCRETE_STATES"
inputs = []
outputs = ["DISCRETE_STATES"]
intent = "Declaration DISCRETE_STATES of ssot_axiom_schema."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "DiscreteState"
inputs = []
outputs = ["DiscreteState"]
intent = "Declaration DiscreteState of ssot_axiom_schema."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "ZoneElement"
inputs = []
outputs = ["ZoneElement"]
intent = "Declaration ZoneElement of ssot_axiom_schema."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "Zone"
inputs = []
outputs = ["Zone"]
intent = "Declaration Zone of ssot_axiom_schema."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "SpatialTopologySpec"
inputs = []
outputs = ["SpatialTopologySpec"]
intent = "Declaration SpatialTopologySpec of ssot_axiom_schema."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "ValidationRule"
inputs = []
outputs = ["ValidationRule"]
intent = "Declaration ValidationRule of ssot_axiom_schema."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "DictionaryField"
inputs = []
outputs = ["DictionaryField"]
intent = "Declaration DictionaryField of ssot_axiom_schema."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "DataDictionarySpec"
inputs = []
outputs = ["DataDictionarySpec"]
intent = "Declaration DataDictionarySpec of ssot_axiom_schema."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "PrimaryCta"
inputs = []
outputs = ["PrimaryCta"]
intent = "Declaration PrimaryCta of ssot_axiom_schema."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "StateView"
inputs = []
outputs = ["StateView"]
intent = "Declaration StateView of ssot_axiom_schema."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "ZoneStates"
inputs = []
outputs = ["ZoneStates"]
intent = "Declaration ZoneStates of ssot_axiom_schema."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "DiscreteStateSpec"
inputs = []
outputs = ["DiscreteStateSpec"]
intent = "Declaration DiscreteStateSpec of ssot_axiom_schema."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "TransitionCondition"
inputs = []
outputs = ["TransitionCondition"]
intent = "Declaration TransitionCondition of ssot_axiom_schema."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "TransitionAction"
inputs = []
outputs = ["TransitionAction"]
intent = "Declaration TransitionAction of ssot_axiom_schema."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "Transition"
inputs = []
outputs = ["Transition"]
intent = "Declaration Transition of ssot_axiom_schema."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "TransitionSpec"
inputs = []
outputs = ["TransitionSpec"]
intent = "Declaration TransitionSpec of ssot_axiom_schema."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "UrlSearchParam"
inputs = []
outputs = ["UrlSearchParam"]
intent = "Declaration UrlSearchParam of ssot_axiom_schema."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "ColdStartInvariant"
inputs = []
outputs = ["ColdStartInvariant"]
intent = "Declaration ColdStartInvariant of ssot_axiom_schema."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "OutboundShortcut"
inputs = []
outputs = ["OutboundShortcut"]
intent = "Declaration OutboundShortcut of ssot_axiom_schema."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "CrossPageNavigationSpec"
inputs = []
outputs = ["CrossPageNavigationSpec"]
intent = "Declaration CrossPageNavigationSpec of ssot_axiom_schema."
requires = []
ensures = []
invariant = []

[[interfaces]]
symbol = "LivingSpec"
inputs = []
outputs = ["LivingSpec"]
intent = "Inert declaration LivingSpec."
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
