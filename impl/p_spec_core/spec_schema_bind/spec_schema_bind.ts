/** Closed schema port of @P_spec_core. Zod binding lives in spec_axiom_validate. */

import type { JsonValue, LivingSpec } from "../../p_ssot/ssot_axiom_schema/ssot_axiom_schema";
import type { ValidationResult } from "../../p_ssot/ssot_rule_catalog/ssot_rule_catalog";

export type ValidateSpec = (spec: JsonValue, domainPacks: readonly string[]) => ValidationResult;

/** Closed shape of stored specs, including the built-in fixture bound by spec_store_read. */
export type StoredLivingSpec = LivingSpec;

export type ParseResult =
  | { readonly ok: true; readonly spec: LivingSpec }
  | { readonly ok: false; readonly result: ValidationResult };
