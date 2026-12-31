import type { LivingSpec } from "../../p_ssot/ssot_axiom_schema/ssot_axiom_schema";
import type {
  CssBundleManifestSpec,
  LayoutGridSpec,
  MaterialKitSpec,
  ThemePairRecord,
} from "../../p_ssot/ssot_design_schema/ssot_design_schema";
import type {
  FrontendHandoffBundle,
  JoinVerifyRecord,
} from "../../p_ssot/ssot_handoff_contract/ssot_handoff_contract";

export interface JoinVerifyInput {
  readonly page_id: string;
  readonly flow_version: string;
  readonly flow_spec: LivingSpec;
  readonly theme: ThemePairRecord;
  readonly layout_grid: LayoutGridSpec;
  readonly css_manifest: CssBundleManifestSpec;
  readonly material_kit: MaterialKitSpec | null;
  readonly verified_at?: string;
}

export interface HandoffStore {
  readonly writeJoinRecord: (handoffDir: string, record: JoinVerifyRecord) => void;
  readonly readJoinRecord: (handoffDir: string, pageId: string, joinId: string) => JoinVerifyRecord | null;
  readonly readBundle: (handoffDir: string, pageId: string, version: string) => FrontendHandoffBundle | null;
}
