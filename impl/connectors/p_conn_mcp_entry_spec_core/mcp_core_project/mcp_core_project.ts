/** Wire shapes for @P_conn_mcp_entry_spec_core. */

import type { AxiomCatalog, CommitCall, CommitResult, ListResult, PageRef, ReadResult, RenderCall, RenderResult, ValidateCall } from "../../../p_ssot/ssot_mcp_contract/ssot_mcp_contract";
import type { ValidationResult } from "../../../p_ssot/ssot_rule_catalog/ssot_rule_catalog";

export type ValidateSpecCall = ValidateCall;
export type ValidateSpecReply = ValidationResult;
export type GetAxiomCatalogCall = null;
export type GetAxiomCatalogReply = AxiomCatalog;
export type GetPageCall = PageRef;
export type GetPageReply = ReadResult;
export type GetPageListCall = string;
export type GetPageListReply = ListResult;
export type RenderWireframeCall = RenderCall;
export type RenderWireframeReply = RenderResult;
export type CommitVersionCall = CommitCall;
export type CommitVersionReply = CommitResult;

export type WireCall = ValidateSpecCall | GetAxiomCatalogCall | GetPageCall | GetPageListCall | RenderWireframeCall | CommitVersionCall;
export type WireReply = ValidateSpecReply | GetAxiomCatalogReply | GetPageReply | GetPageListReply | RenderWireframeReply | CommitVersionReply;
