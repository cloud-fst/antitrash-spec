import type {
  CombinatorialMatrix,
  Scenario,
  ScenarioCategory,
  ScenarioQuery,
  StaticScenarioEntry,
} from "../../p_ssot/ssot_scenario_query/ssot_scenario_query";

export type ScenarioSet = readonly Scenario[];

export type StaticScenarioCategory = Exclude<ScenarioCategory, "combinatorial">;

export type StaticScenarioBank = Readonly<
  Record<StaticScenarioCategory, readonly StaticScenarioEntry[]>
>;

export interface ScenarioBank {
  readonly static_banks: StaticScenarioBank;
  readonly combinatorial: CombinatorialMatrix;
}

export type ResolveScenarios = (query: ScenarioQuery) => ScenarioSet;

export type ComposeScenarios = (
  bank: ScenarioBank,
  query: ScenarioQuery
) => ScenarioSet;
