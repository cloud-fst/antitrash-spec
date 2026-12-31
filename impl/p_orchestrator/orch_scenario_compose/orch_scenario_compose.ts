import {
  DEFAULT_MAX_SCENARIOS,
  HARD_MAX_SCENARIOS,
  SCENARIO_QUERY_CATEGORIES,
  type FactorItem,
  type GuidelineLens,
  type PageTraitKey,
  type PageTraits,
  type RedlineRule,
  type Scenario,
  type ScenarioAxes,
  type ScenarioDimensions,
  type ScenarioQuery,
  type ScenarioQueryCategory,
  type StaticScenarioEntry,
} from "../../p_ssot/ssot_scenario_query/ssot_scenario_query";
import type {
  ScenarioBank,
  ScenarioSet,
  StaticScenarioCategory,
} from "../orch_scenario_port/orch_scenario_port";

export class ScenarioQueryError extends Error {
  public readonly code: string;

  public constructor(code: string, message: string) {
    super(message);
    this.name = "ScenarioQueryError";
    this.code = code;
  }
}

const VALID_QUERY_CATEGORIES: ReadonlySet<string> = new Set(
  SCENARIO_QUERY_CATEGORIES
);

const STATIC_CATEGORIES: readonly StaticScenarioCategory[] = [
  "nng",
  "baymard",
  "carbon",
  "walkthrough",
];

const ROUND_TAG_WEIGHTS: Readonly<
  Record<1 | 2 | 3, Readonly<Record<string, number>>>
> = {
  1: {
    core_flow: 4,
    form_guard: 4,
    authz_escalation: 3,
    five_states: 3,
  },
  2: {
    conflict_409: 5,
    revoked_403: 5,
    cold_start_empty: 4,
    partial_fault: 4,
  },
  3: {
    hotspot_regression: 5,
    conflict_409: 3,
    revoked_403: 3,
    partial_fault: 2,
  },
};

function fnv1a32(input: string): number {
  let hash = 0x811c9dc5;
  for (let i = 0; i < input.length; i += 1) {
    hash ^= input.charCodeAt(i);
    hash = Math.imul(hash, 0x01000193) >>> 0;
  }
  return hash >>> 0;
}

function validateQuery(query: ScenarioQuery): {
  readonly category: ScenarioQueryCategory;
  readonly cap: number;
  readonly roundIndex: number;
  readonly hotspotTokens: readonly string[];
} {
  if (
    typeof query.category !== "string" ||
    !VALID_QUERY_CATEGORIES.has(query.category)
  ) {
    throw new ScenarioQueryError(
      "ERR_INVALID_SCENARIO_CATEGORY",
      `Invalid scenario category: ${String(query.category)}`
    );
  }

  if (query.max_scenarios !== undefined) {
    if (
      !Number.isInteger(query.max_scenarios) ||
      query.max_scenarios < 1 ||
      query.max_scenarios > HARD_MAX_SCENARIOS
    ) {
      throw new ScenarioQueryError(
        "ERR_INVALID_MAX_SCENARIOS",
        `max_scenarios must be an integer in 1..${HARD_MAX_SCENARIOS}, got ${String(query.max_scenarios)}`
      );
    }
  }

  if (query.limit !== undefined) {
    if (!Number.isInteger(query.limit) || query.limit < 1) {
      throw new ScenarioQueryError(
        "ERR_INVALID_SCENARIO_LIMIT",
        `limit must be an integer >= 1, got ${String(query.limit)}`
      );
    }
  }

  if (query.round_index !== undefined) {
    if (!Number.isInteger(query.round_index) || query.round_index < 1) {
      throw new ScenarioQueryError(
        "ERR_INVALID_ROUND_INDEX",
        `round_index must be an integer >= 1, got ${String(query.round_index)}`
      );
    }
  }

  const baseCap = query.max_scenarios ?? DEFAULT_MAX_SCENARIOS;
  const cap =
    query.limit !== undefined
      ? Math.min(baseCap, query.limit, HARD_MAX_SCENARIOS)
      : baseCap;
  const roundIndex = query.round_index ?? 1;
  const hotspotTokens = (query.hotspot_zones ?? [])
    .map((z) => z.trim().toLowerCase())
    .filter((z) => z.length > 0);

  return {
    category: query.category,
    cap,
    roundIndex,
    hotspotTokens,
  };
}

function passesTraits(
  requiredTraits: readonly PageTraitKey[],
  excludedTraits: readonly PageTraitKey[],
  pageTraits?: PageTraits
): boolean {
  if (pageTraits === undefined) {
    return true;
  }
  for (const req of requiredTraits) {
    if (!pageTraits[req]) {
      return false;
    }
  }
  for (const exc of excludedTraits) {
    if (pageTraits[exc]) {
      return false;
    }
  }
  return true;
}

function matchesDimFilter(
  value: string,
  filter?: readonly string[]
): boolean {
  if (filter === undefined || filter.length === 0) {
    return true;
  }
  const lower = value.toLowerCase();
  return filter.some((entry) => {
    const token = entry.trim().toLowerCase();
    return token.length > 0 && (lower === token || lower.includes(token));
  });
}

function passesAxesDimensions(
  axes: ScenarioAxes,
  dimensions?: ScenarioDimensions
): boolean {
  if (dimensions === undefined) {
    return true;
  }
  return (
    matchesDimFilter(axes.actor, dimensions.actors) &&
    matchesDimFilter(axes.action, dimensions.actions) &&
    matchesDimFilter(axes.chaos, dimensions.chaos)
  );
}

function computeRoundBoost(
  tags: readonly string[],
  roundIndex: number
): number {
  const bucket: 1 | 2 | 3 = roundIndex === 1 ? 1 : roundIndex === 2 ? 2 : 3;
  const table = ROUND_TAG_WEIGHTS[bucket];
  let total = 0;
  for (const tag of tags) {
    const weight = table[tag];
    if (weight !== undefined) {
      total += weight;
    }
  }
  return total;
}

function computeHotspotBoost(
  zoneHints: readonly string[],
  tags: readonly string[],
  id: string,
  hotspotTokens: readonly string[]
): number {
  if (hotspotTokens.length === 0) {
    return 0;
  }
  const haystack = [
    ...zoneHints.map((z) => z.toLowerCase()),
    ...tags.map((t) => t.toLowerCase()),
    id.toLowerCase(),
  ];
  let matches = 0;
  for (const token of hotspotTokens) {
    if (haystack.some((h) => h === token || h.includes(token))) {
      matches += 1;
    }
  }
  return matches * 20;
}

function projectStaticEntry(entry: StaticScenarioEntry): Scenario {
  return {
    id: entry.id,
    category: entry.category,
    risk_weight: entry.risk_weight,
    axes: entry.axes,
    precondition: entry.precondition,
    trigger: entry.trigger,
    expected_invariant: entry.expected_invariant,
    common_trap: entry.common_trap,
    gap_kind: entry.gap_kind,
  };
}

function projectRedlineRule(rule: RedlineRule): Scenario {
  return {
    id: rule.id,
    category: "combinatorial",
    risk_weight: rule.risk_weight,
    axes: {
      actor: rule.actor_id,
      action: rule.action_id,
      chaos: rule.chaos_id,
      guideline_ref: rule.guideline_ref,
    },
    precondition: rule.precondition,
    trigger: rule.trigger,
    expected_invariant: rule.expected_invariant,
    common_trap: rule.common_trap,
    gap_kind: rule.gap_kind,
  };
}

function scoreAndSortStatic(
  entries: readonly StaticScenarioEntry[],
  query: ScenarioQuery,
  roundIndex: number,
  hotspotTokens: readonly string[]
): readonly Scenario[] {
  const filtered = entries.filter(
    (entry) =>
      passesTraits(
        entry.required_traits,
        entry.excluded_traits,
        query.page_traits
      ) && passesAxesDimensions(entry.axes, query.dimensions)
  );

  const scored = filtered.map((entry) => ({
    entry,
    score:
      entry.risk_weight * 5 +
      computeRoundBoost(entry.tags, roundIndex) +
      computeHotspotBoost(
        entry.zone_hints,
        entry.tags,
        entry.id,
        hotspotTokens
      ),
    tie: fnv1a32(`${roundIndex}:static:${entry.id}`),
  }));

  scored.sort((a, b) => {
    if (b.score !== a.score) {
      return b.score - a.score;
    }
    if (a.tie !== b.tie) {
      return a.tie - b.tie;
    }
    return a.entry.id.localeCompare(b.entry.id);
  });

  return scored.map((item) => projectStaticEntry(item.entry));
}

function selectRedlines(
  rules: readonly RedlineRule[],
  query: ScenarioQuery,
  roundIndex: number,
  hotspotTokens: readonly string[],
  quota: number
): {
  readonly scenarios: readonly Scenario[];
  readonly coveredPairs: Set<string>;
  readonly usedTriples: Set<string>;
} {
  const coveredPairs = new Set<string>();
  const usedTriples = new Set<string>();

  if (quota <= 0) {
    return { scenarios: [], coveredPairs, usedTriples };
  }

  const filtered = rules.filter(
    (rule) =>
      passesTraits(
        rule.required_traits,
        rule.excluded_traits,
        query.page_traits
      ) &&
      passesAxesDimensions(
        {
          actor: rule.actor_id,
          action: rule.action_id,
          chaos: rule.chaos_id,
          guideline_ref: rule.guideline_ref,
        },
        query.dimensions
      )
  );

  const scored = filtered.map((rule) => ({
    rule,
    score:
      rule.risk_weight * 5 +
      computeRoundBoost(rule.tags, roundIndex) +
      computeHotspotBoost(rule.zone_hints, rule.tags, rule.id, hotspotTokens),
    tie: fnv1a32(`${roundIndex}:redline:${rule.id}`),
  }));

  scored.sort((a, b) => {
    if (b.score !== a.score) {
      return b.score - a.score;
    }
    if (a.tie !== b.tie) {
      return a.tie - b.tie;
    }
    return a.rule.id.localeCompare(b.rule.id);
  });

  const selected = scored.slice(0, quota).map((item) => {
    const r = item.rule;
    coveredPairs.add(`aa:${r.actor_id}|${r.action_id}`);
    coveredPairs.add(`ac:${r.action_id}|${r.chaos_id}`);
    coveredPairs.add(`rc:${r.actor_id}|${r.chaos_id}`);
    usedTriples.add(`${r.actor_id}|${r.action_id}|${r.chaos_id}`);
    return projectRedlineRule(r);
  });

  return { scenarios: selected, coveredPairs, usedTriples };
}

function selectGuidelineLens(
  lenses: readonly GuidelineLens[],
  tags: readonly string[]
): GuidelineLens {
  const tagSet = new Set(tags);
  let best: GuidelineLens | null = null;
  let bestOverlap = -1;
  for (const lens of lenses) {
    let overlap = 0;
    for (const tag of lens.match_tags) {
      if (tagSet.has(tag)) {
        overlap += 1;
      }
    }
    if (overlap > bestOverlap) {
      bestOverlap = overlap;
      best = lens;
    }
  }
  if (best !== null) {
    return best;
  }
  return {
    id: "lens_default",
    guideline_ref: "Combinatorial UX Matrix",
    match_tags: [],
    expected_invariant_hint:
      "Preserve deterministic state transitions and explicit user recovery.",
    common_trap_hint:
      "Leaving unhandled edge transitions or silent state drift.",
    gap_kind: "UNHANDLED_EDGE",
  };
}

function buildPairwiseScenario(
  actor: FactorItem,
  action: FactorItem,
  chaos: FactorItem,
  lenses: readonly GuidelineLens[]
): Scenario {
  const mergedTags = [...actor.tags, ...action.tags, ...chaos.tags];
  const lens = selectGuidelineLens(lenses, mergedTags);
  const avgRisk = Math.min(
    10,
    Math.max(
      1,
      Math.round((actor.risk_weight + action.risk_weight + chaos.risk_weight) / 3)
    )
  );
  return {
    id: `comb-${actor.id}-${action.id}-${chaos.id}`,
    category: "combinatorial",
    risk_weight: avgRisk,
    axes: {
      actor: actor.id,
      action: action.id,
      chaos: chaos.id,
      guideline_ref: lens.guideline_ref,
    },
    precondition: `${actor.precondition_hint}; ${action.precondition_hint}; ${chaos.precondition_hint}.`,
    trigger: `${actor.label} ${action.trigger_hint} while ${chaos.trigger_hint}.`,
    expected_invariant: `${action.invariant_hint}; ${chaos.invariant_hint}. ${lens.expected_invariant_hint}`,
    common_trap: `${chaos.trap_hint}; ${action.trap_hint}. ${lens.common_trap_hint}`,
    gap_kind: chaos.gap_kind,
  };
}

function selectPairwise(
  bank: ScenarioBank,
  query: ScenarioQuery,
  roundIndex: number,
  hotspotTokens: readonly string[],
  coveredPairs: Set<string>,
  usedTriples: Set<string>,
  quota: number
): readonly Scenario[] {
  if (quota <= 0) {
    return [];
  }

  const actors = bank.combinatorial.actors.filter(
    (item) =>
      passesTraits(item.required_traits, item.excluded_traits, query.page_traits) &&
      matchesDimFilter(item.id, query.dimensions?.actors)
  );
  const actions = bank.combinatorial.actions.filter(
    (item) =>
      passesTraits(item.required_traits, item.excluded_traits, query.page_traits) &&
      matchesDimFilter(item.id, query.dimensions?.actions)
  );
  const chaos = bank.combinatorial.chaos.filter(
    (item) =>
      passesTraits(item.required_traits, item.excluded_traits, query.page_traits) &&
      matchesDimFilter(item.id, query.dimensions?.chaos)
  );

  // Empty-axis fallback: return [] cleanly without throwing when any axis prunes to zero.
  if (actors.length === 0 || actions.length === 0 || chaos.length === 0) {
    return [];
  }

  interface CandidateTriple {
    readonly tripleKey: string;
    readonly id: string;
    readonly actor: FactorItem;
    readonly action: FactorItem;
    readonly chaos: FactorItem;
    readonly pAA: string;
    readonly pAC: string;
    readonly pRC: string;
    readonly baseScore: number;
    readonly tie: number;
  }

  const candidates: CandidateTriple[] = [];
  for (const actor of actors) {
    for (const action of actions) {
      for (const ch of chaos) {
        const tripleKey = `${actor.id}|${action.id}|${ch.id}`;
        if (usedTriples.has(tripleKey)) {
          continue;
        }
        const id = `comb-${actor.id}-${action.id}-${ch.id}`;
        const mergedTags = [...actor.tags, ...action.tags, ...ch.tags];
        const baseScore =
          (actor.risk_weight + action.risk_weight + ch.risk_weight) * 4 +
          computeRoundBoost(mergedTags, roundIndex) +
          computeHotspotBoost(mergedTags, mergedTags, id, hotspotTokens);
        candidates.push({
          tripleKey,
          id,
          actor,
          action,
          chaos: ch,
          pAA: `aa:${actor.id}|${action.id}`,
          pAC: `ac:${action.id}|${ch.id}`,
          pRC: `rc:${actor.id}|${ch.id}`,
          baseScore,
          tie: fnv1a32(`${roundIndex}:pair:${id}`),
        });
      }
    }
  }

  const picked: Scenario[] = [];
  const chosenKeys = new Set<string>();

  for (let step = 0; step < quota; step += 1) {
    let best: CandidateTriple | null = null;
    let bestUncovered = -1;

    for (const cand of candidates) {
      if (chosenKeys.has(cand.tripleKey)) {
        continue;
      }
      const uncovered =
        (coveredPairs.has(cand.pAA) ? 0 : 1) +
        (coveredPairs.has(cand.pAC) ? 0 : 1) +
        (coveredPairs.has(cand.pRC) ? 0 : 1);

      if (best === null) {
        best = cand;
        bestUncovered = uncovered;
        continue;
      }

      if (uncovered !== bestUncovered) {
        if (uncovered > bestUncovered) {
          best = cand;
          bestUncovered = uncovered;
        }
        continue;
      }
      if (cand.baseScore !== best.baseScore) {
        if (cand.baseScore > best.baseScore) {
          best = cand;
        }
        continue;
      }
      if (cand.tie !== best.tie) {
        if (cand.tie < best.tie) {
          best = cand;
        }
        continue;
      }
      if (cand.id.localeCompare(best.id) < 0) {
        best = cand;
      }
    }

    if (best === null) {
      break;
    }

    chosenKeys.add(best.tripleKey);
    coveredPairs.add(best.pAA);
    coveredPairs.add(best.pAC);
    coveredPairs.add(best.pRC);
    picked.push(
      buildPairwiseScenario(
        best.actor,
        best.action,
        best.chaos,
        bank.combinatorial.guideline_lenses
      )
    );
  }

  return picked;
}

function deduplicateAndSlice(
  items: readonly Scenario[],
  cap: number
): readonly Scenario[] {
  const seen = new Set<string>();
  const out: Scenario[] = [];
  for (const item of items) {
    if (seen.has(item.id)) {
      continue;
    }
    seen.add(item.id);
    out.push(item);
    if (out.length >= cap) {
      break;
    }
  }
  return out;
}

function pickDiverseStatic(
  bank: ScenarioBank,
  query: ScenarioQuery,
  roundIndex: number,
  hotspotTokens: readonly string[],
  quota: number
): readonly Scenario[] {
  if (quota <= 0) {
    return [];
  }
  const perCategory = STATIC_CATEGORIES.map((cat) =>
    scoreAndSortStatic(bank.static_banks[cat], query, roundIndex, hotspotTokens)
  );
  const cursors = perCategory.map(() => 0);
  const collected: Scenario[] = [];

  while (collected.length < quota) {
    let progressed = false;
    for (let i = 0; i < perCategory.length; i += 1) {
      const list = perCategory[i];
      const cursor = cursors[i];
      if (list !== undefined && cursor !== undefined && cursor < list.length) {
        const nextItem = list[cursor];
        if (nextItem !== undefined) {
          collected.push(nextItem);
          cursors[i] = cursor + 1;
          progressed = true;
          if (collected.length >= quota) {
            break;
          }
        }
      }
    }
    if (!progressed) {
      break;
    }
  }

  return collected;
}

export function composeScenarios(
  bank: ScenarioBank,
  query: ScenarioQuery
): ScenarioSet {
  const { category, cap, roundIndex, hotspotTokens } = validateQuery(query);

  if (
    category === "nng" ||
    category === "baymard" ||
    category === "carbon" ||
    category === "walkthrough"
  ) {
    const ranked = scoreAndSortStatic(
      bank.static_banks[category],
      query,
      roundIndex,
      hotspotTokens
    );
    return deduplicateAndSlice(ranked, cap);
  }

  if (category === "combinatorial") {
    const redlineQuota = Math.min(4, cap);
    const { scenarios: redlines, coveredPairs, usedTriples } = selectRedlines(
      bank.combinatorial.redline_combinations,
      query,
      roundIndex,
      hotspotTokens,
      redlineQuota
    );
    const pairwiseQuota = Math.max(0, cap - redlines.length);
    const pairwise = selectPairwise(
      bank,
      query,
      roundIndex,
      hotspotTokens,
      coveredPairs,
      usedTriples,
      pairwiseQuota
    );
    return deduplicateAndSlice([...redlines, ...pairwise], cap);
  }

  // Unified "all" mode: Redline (up to 3) + Pairwise (up to 3) + Static UX spillover up to cap.
  const redlineQuota = Math.min(3, cap);
  const { scenarios: redlines, coveredPairs, usedTriples } = selectRedlines(
    bank.combinatorial.redline_combinations,
    query,
    roundIndex,
    hotspotTokens,
    redlineQuota
  );
  const pairwiseQuota = Math.min(3, Math.max(0, cap - redlines.length));
  const pairwise = selectPairwise(
    bank,
    query,
    roundIndex,
    hotspotTokens,
    coveredPairs,
    usedTriples,
    pairwiseQuota
  );
  const staticQuota = Math.max(0, cap - redlines.length - pairwise.length);
  const staticSelected = pickDiverseStatic(
    bank,
    query,
    roundIndex,
    hotspotTokens,
    staticQuota
  );

  return deduplicateAndSlice(
    [...redlines, ...pairwise, ...staticSelected],
    cap
  );
}
