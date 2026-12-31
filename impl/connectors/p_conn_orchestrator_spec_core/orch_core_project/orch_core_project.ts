/** Wire shapes for @P_conn_orchestrator_spec_core. */

import type { AxiomCatalog, CandidateInput, DiffCall, PageRef, ReadResult, SaveResult, SpecDiff, ValidateCall } from "../../../p_ssot/ssot_mcp_contract/ssot_mcp_contract";
import type { ValidationResult } from "../../../p_ssot/ssot_rule_catalog/ssot_rule_catalog";

export type ValidateSpecCall = ValidateCall;
export type ValidateSpecReply = ValidationResult;
export type GetAxiomCatalogCall = null;
export type GetAxiomCatalogReply = AxiomCatalog;
export type GetPageCall = PageRef;
export type GetPageReply = ReadResult;
export type SaveCandidateCall = CandidateInput;
export type SaveCandidateReply = SaveResult;
export type DiffSpecsCall = DiffCall;
export type DiffSpecsReply = SpecDiff;

export type WireCall = ValidateSpecCall | GetAxiomCatalogCall | GetPageCall | SaveCandidateCall | DiffSpecsCall;
export type WireReply = ValidateSpecReply | GetAxiomCatalogReply | GetPageReply | SaveCandidateReply | DiffSpecsReply;
