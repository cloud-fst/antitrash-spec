/** Closed view shapes between the Playground server and its renderer. */

import type { DriverSource } from "../../p_ssot/ssot_run_state/ssot_run_state";

export type IndexPageView = {
  readonly page_ids: readonly string[];
};

export type PlaygroundPageView = {
  readonly page_id: string | null;
  readonly has_rounds: boolean;
};

export type RoundUpdatedEvent = {
  readonly page_id: string;
  readonly updated_at: string;
  readonly latest_round: number | null;
  readonly driver_source?: DriverSource;
};
