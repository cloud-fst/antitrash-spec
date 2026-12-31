/** Fills role templates from a LoopSkillPack. Holds no role policy of its own. */

import type { JsonValue } from "../../p_ssot/ssot_axiom_schema/ssot_axiom_schema";
import { PROMPT_SLOTS, type PromptSlot } from "../../p_ssot/ssot_loop_skill/ssot_loop_skill";
import type { Scenario } from "../../p_ssot/ssot_scenario_query/ssot_scenario_query";
import type { AssemblePrompt } from "../orch_pipeline_port/orch_pipeline_port";

export class PromptError extends Error {
  constructor(message: string) {
    super(message);
    this.name = "PromptError";
  }
}

function isFiveElementScenario(item: JsonValue): item is Scenario & JsonValue {
  if (item === null || typeof item !== "object" || Array.isArray(item)) {
    return false;
  }
  const rec = item as { readonly [key: string]: JsonValue };
  const axes = rec.axes;
  if (axes === null || typeof axes !== "object" || Array.isArray(axes)) {
    return false;
  }
  const axesRec = axes as { readonly [key: string]: JsonValue };
  return (
    typeof rec.id === "string" &&
    typeof rec.category === "string" &&
    typeof rec.risk_weight === "number" &&
    typeof rec.precondition === "string" &&
    typeof rec.trigger === "string" &&
    typeof rec.expected_invariant === "string" &&
    typeof rec.common_trap === "string" &&
    typeof rec.gap_kind === "string" &&
    typeof axesRec.actor === "string" &&
    typeof axesRec.action === "string" &&
    typeof axesRec.chaos === "string" &&
    typeof axesRec.guideline_ref === "string"
  );
}

function formatScenariosSlot(value: JsonValue): string {
  if (!Array.isArray(value)) {
    return typeof value === "string" ? value : JSON.stringify(value, null, 1);
  }
  if (value.length === 0) {
    return "[]";
  }
  if (!value.every((entry) => isFiveElementScenario(entry))) {
    return JSON.stringify(value, null, 1);
  }
  return value
    .map((sc, idx) => {
      const s = sc as Scenario;
      return [
        `${idx + 1}. [${s.id}] (${s.category}, risk=${s.risk_weight}, gap_kind=${s.gap_kind})`,
        `   Axes: actor=${s.axes.actor} | action=${s.axes.action} | chaos=${s.axes.chaos} | guideline=${s.axes.guideline_ref}`,
        `   Precondition: ${s.precondition}`,
        `   Trigger: ${s.trigger}`,
        `   Expected Invariant: ${s.expected_invariant}`,
        `   Common Trap: ${s.common_trap}`,
      ].join("\n");
    })
    .join("\n\n");
}

const render = (slot: PromptSlot, v: JsonValue): string => {
  if (slot === "scenarios") {
    return formatScenariosSlot(v);
  }
  return typeof v === "string" ? v : JSON.stringify(v, null, 1);
};

export const assemblePrompt: AssemblePrompt = (pack, role, context) => {
  if (!Object.hasOwn(pack.roles, role)) throw new PromptError(`Skill pack ${pack.pack_id} has no role ${role}.`);
  const skill = pack.roles[role];
  const user_prompt = skill.user_template.replace(/\{\{\s*([a-z_]+)\s*\}\}/g, (_, slot: string) => {
    if (!(PROMPT_SLOTS as readonly string[]).includes(slot)) throw new PromptError(`Unknown prompt slot ${slot}.`);
    const typedSlot = slot as PromptSlot;
    const value = context[typedSlot];
    if (value === undefined) throw new PromptError(`Slot ${slot} is not available to role ${role}.`);
    return render(typedSlot, value);
  });
  return { role, system_prompt: skill.system_prompt, user_prompt, temperature: skill.temperature };
};
