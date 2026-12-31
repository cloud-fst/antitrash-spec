import type {
  CombinatorialMatrix,
  ScenarioQuery,
  StaticScenarioEntry,
} from "../../p_ssot/ssot_scenario_query/ssot_scenario_query";
import type {
  ScenarioBank,
  ScenarioSet,
} from "../orch_scenario_port/orch_scenario_port";
import {
  composeScenarios,
  ScenarioQueryError,
} from "../orch_scenario_compose/orch_scenario_compose";
import baymardRaw from "./baymard.json";
import carbonRaw from "./carbon.json";
import combinatorialRaw from "./combinatorial.json";
import nngRaw from "./nng.json";
import walkthroughRaw from "./walkthrough.json";

export class ScenarioError extends Error {
  public readonly code: string;

  public constructor(code: string, message: string) {
    super(message);
    this.name = "ScenarioError";
    this.code = code;
  }
}

const SCENARIO_BANK: ScenarioBank = {
  static_banks: {
    nng: nngRaw as unknown as readonly StaticScenarioEntry[],
    baymard: baymardRaw as unknown as readonly StaticScenarioEntry[],
    carbon: carbonRaw as unknown as readonly StaticScenarioEntry[],
    walkthrough: walkthroughRaw as unknown as readonly StaticScenarioEntry[],
  },
  combinatorial: combinatorialRaw as unknown as CombinatorialMatrix,
};

export function resolveScenarios(query: ScenarioQuery): ScenarioSet {
  try {
    return composeScenarios(SCENARIO_BANK, query);
  } catch (err: unknown) {
    if (err instanceof ScenarioQueryError) {
      throw new ScenarioError(err.code, err.message);
    }
    throw err;
  }
}
