/** Abstract pipeline port and the collaborators it consumes. */

import type { JsonValue } from "../../p_ssot/ssot_axiom_schema/ssot_axiom_schema";
import type { InvokeRequest, InvokeResult, LoopRole } from "../../p_ssot/ssot_invoke_contract/ssot_invoke_contract";
import type { PromptSlot } from "../../p_ssot/ssot_loop_skill/ssot_loop_skill";
import type { AxiomCatalog, CandidateInput, DiffCall, PageRef, ProposeCall, ProposeResult, ReadResult, SaveResult, SpecDiff, ValidateCall } from "../../p_ssot/ssot_mcp_contract/ssot_mcp_contract";
import type { ValidationResult } from "../../p_ssot/ssot_rule_catalog/ssot_rule_catalog";
import type { ResolveScenarios } from "../orch_scenario_port/orch_scenario_port";
import type { PipelineRunOptions } from "../orch_run_port/orch_run_port";
import type { LoadLoopSkillPack, SkillPack } from "../orch_skill_port/orch_skill_port";

/** Only the slots present here are visible to the role. */
export type PromptContext = { readonly [S in PromptSlot]?: JsonValue };

export type AssembledPrompt = {
  readonly role: LoopRole;
  readonly system_prompt: string;
  readonly user_prompt: string;
  readonly temperature: number | null;
};

export type AssemblePrompt = (pack: SkillPack, role: LoopRole, context: PromptContext) => AssembledPrompt;
export type Invoke = (request: InvokeRequest) => Promise<InvokeResult>;
export type Judge = (call: ValidateCall) => ValidationResult;
export type DescribeAxioms = () => AxiomCatalog;
export type ReadPage = (ref: PageRef) => ReadResult;
export type SaveCandidate = (input: CandidateInput) => SaveResult;
export type DiffSpecs = (call: DiffCall) => SpecDiff;

export type PipelineDeps = {
  readonly loadLoopSkillPack: LoadLoopSkillPack;
  readonly resolveScenarios: ResolveScenarios;
  readonly assemblePrompt: AssemblePrompt;
  readonly invoke: Invoke;
  readonly judge: Judge;
  readonly describeAxioms: DescribeAxioms;
  readonly readPage: ReadPage;
  readonly saveCandidate: SaveCandidate;
};

export type DispatcherDeps = PipelineDeps & { readonly diffSpecs: DiffSpecs };

export type RunPipeline = (call: ProposeCall, deps: PipelineDeps, options?: PipelineRunOptions) => Promise<ProposeResult>;
