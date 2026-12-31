/** Domain rule pack port. Packs plug in through a keyed registry. */

import type { LivingSpec } from "../../p_ssot/ssot_axiom_schema/ssot_axiom_schema";
import type { RuleDescriptor, Violation } from "../../p_ssot/ssot_rule_catalog/ssot_rule_catalog";

export type RuleEvaluator = (spec: LivingSpec) => readonly Violation[];

export type RuleVocabulary = {
  readonly events: readonly string[];
  readonly guards: readonly string[];
  readonly actions: readonly string[];
};

export type DomainPack = {
  readonly pack_id: string;
  readonly rules: readonly RuleDescriptor[];
  readonly vocabulary: RuleVocabulary;
  readonly evaluators: { readonly [rule_id: string]: RuleEvaluator };
};

export type DomainPackRegistry = { readonly [pack_id: string]: DomainPack };
