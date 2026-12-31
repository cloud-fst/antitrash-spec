/** Deterministic grayscale wireframe compiler producing one self-contained HTML document. */

import {
  DISCRETE_STATES,
  type DiscreteState,
  type LivingSpec,
  type Transition,
  type Zone,
  type ZoneElement,
} from "../../p_ssot/ssot_axiom_schema/ssot_axiom_schema";
import type { SpecDiff } from "../../p_ssot/ssot_mcp_contract/ssot_mcp_contract";

const ESCAPES: { readonly [c: string]: string } = { "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" };
const esc = (s: string): string => s.replace(/[&<>"']/g, (c) => ESCAPES[c] ?? c);

const STYLE = `
*{box-sizing:border-box}
body{margin:0;font:14px/1.45 system-ui,sans-serif;color:#222;background:#f4f4f4}
.wf-bar{display:flex;flex-wrap:wrap;gap:8px;align-items:center;padding:10px 16px;background:#fff;border-bottom:1px solid #bbb;position:sticky;top:0;z-index:5}
.wf-bar h1{font-size:15px;margin:0 12px 0 0}
button{font:inherit;color:#222;background:#fff;border:1px solid #888;border-radius:3px;padding:4px 10px;cursor:pointer}
button[aria-pressed=true]{background:#333;color:#fff;border-color:#333}
button:disabled{color:#999;border-style:dashed;cursor:not-allowed}
.wf-main{display:grid;grid-template-columns:repeat(auto-fit,minmax(280px,1fr));gap:12px;padding:16px}
.wf-zone{background:#fff;border:1px solid #999;padding:12px;min-width:0}
.wf-zone[data-component=sidebar]{grid-row:span 2}
.wf-zone[data-component=topbar],.wf-zone[data-component=toolbar],.wf-zone[data-component=filter_bar]{grid-column:1/-1}
.wf-zone[data-component^=overlay]{border-style:dashed;border-width:2px}
.wf-zone header{display:flex;justify-content:space-between;gap:8px;border-bottom:1px solid #ddd;margin-bottom:8px;padding-bottom:4px}
.wf-tag{font:11px monospace;color:#666}
.wf-body{display:flex;flex-wrap:wrap;gap:8px;align-items:flex-start}
.wf-el{border:1px solid #aaa;padding:4px 8px;background:#fafafa;cursor:pointer;max-width:100%;overflow-wrap:anywhere}
.wf-el[data-kind=heading]{font-weight:700;border-color:transparent;background:none;flex-basis:100%;padding-left:0}
.wf-el[data-kind=text]{border-color:transparent;background:none}
.wf-el[data-kind=input],.wf-el[data-kind=select]{flex-basis:100%;color:#777;background:#fff}
.wf-el[data-kind=button]{background:#e4e4e4;border-color:#555;font-weight:600}
.wf-el[data-kind=link]{border-color:transparent;background:none;text-decoration:underline}
.wf-el[data-kind=table]{flex-basis:100%;min-height:90px;background:repeating-linear-gradient(#fff 0 22px,#ddd 22px 23px)}
.wf-el[data-kind=badge]{border-radius:10px;font-size:12px}
.wf-el[data-kind=skeleton]{flex-basis:100%;min-height:40px;background:#e6e6e6;color:#888}
.wf-el[data-kind=notice]{flex-basis:100%;border-left:4px solid #666}
.wf-cta{background:#555;color:#fff}
.wf-flows{margin:0 16px 16px;background:#fff;border:1px solid #999;padding:12px;overflow-x:auto}
.wf-flows table{border-collapse:collapse;width:100%;font-size:12px}
.wf-flows th,.wf-flows td{border:1px solid #ccc;padding:4px 6px;text-align:left}
[hidden]{display:none!important}
`;

const SCRIPT = `
(function(){
  var root=document.documentElement;
  function show(state){
    root.setAttribute('data-state',state);
    document.querySelectorAll('[data-view]').forEach(function(n){n.hidden=n.getAttribute('data-view')!==state;});
    document.querySelectorAll('[data-switch]').forEach(function(n){n.setAttribute('aria-pressed',String(n.getAttribute('data-switch')===state));});
  }
  document.addEventListener('click',function(e){
    var t=e.target.closest('[data-switch]');
    if(t)show(t.getAttribute('data-switch'));
    else if(e.target.closest('[data-retry]'))show('loading');
  });
  document.addEventListener('wf:state',function(e){show(e.detail);});
  show('ready');
})();
`;

function describe(t: Transition): string {
  const cond = t.condition ? ` if ${t.condition.key} == ${t.condition.equals}` : "";
  const guards = t.guards.length ? ` [${t.guards.join(", ")}]` : "";
  return `${t.event}${cond}${guards} -> ${t.next_state}`;
}

export function compileWireframe(spec: LivingSpec, diff: SpecDiff | null): string {
  const flows = spec.transitions.transitions;
  const added = new Set(diff?.added_ids ?? []);
  const changed = new Set(diff?.changed_ids ?? []);
  const mark = (key: string): string => (added.has(key) ? ' data-diff="added"' : changed.has(key) ? ' data-diff="changed"' : "");
  const trigger = (id: string | undefined): string => {
    if (!id) return "";
    const notes = flows.filter((t) => t.trigger_id === id).map(describe);
    return ` data-trigger="${esc(id)}"${notes.length ? ` title="${esc(notes.join("\n"))}"` : ""}`;
  };
  const element = (zone: Zone, e: ZoneElement): string =>
    `<span class="wf-el" tabindex="0" role="button" data-kind="${e.kind}" data-element="${esc(e.element_id)}" data-zone="${esc(zone.zone_id)}"` +
    `${e.field_key ? ` data-field="${esc(e.field_key)}"` : ""}${trigger(e.trigger_id)}${mark(`element:${zone.zone_id}/${e.element_id}`)}>${esc(e.label)}</span>`;

  const states = new Map(spec.discrete_states.zones.map((zs) => [zs.zone_id, zs.states]));
  const zoneHtml = (zone: Zone): string => {
    const views = states.get(zone.zone_id);
    if (!views) throw new Error(`Zone ${zone.zone_id} has no states.`);
    const byId = new Map(zone.elements.map((e) => [e.element_id, e]));
    const body = (name: DiscreteState): string => {
      const sv = views[name];
      const items = sv.visible_elements.map((id) => {
        const e = byId.get(id);
        if (!e) throw new Error(`Unknown element ${id}.`);
        return element(zone, e);
      });
      if (sv.primary_cta) {
        const cap = sv.primary_cta.required_cap ? ` data-cap="${esc(sv.primary_cta.required_cap)}"` : "";
        items.push(`<button class="wf-cta"${trigger(sv.primary_cta.trigger_id)}${cap}>${esc(sv.primary_cta.label)}</button>`);
      }
      if (sv.has_manual_retry) items.push(`<button data-retry>Retry</button>`);
      else if (name === "error_denied") items.push(`<button disabled data-retry-disabled>Retry disabled</button>`);
      return `<div class="wf-body" data-view="${name}" aria-live="${sv.aria_live_mode}"${name === "ready" ? "" : " hidden"}>${items.join("")}</div>`;
    };
    return (
      `<section class="wf-zone" data-zone="${esc(zone.zone_id)}" data-component="${zone.component}"${mark(`zone:${zone.zone_id}`)}>` +
      `<header><strong>${esc(zone.label)}</strong><span class="wf-tag">${zone.component}</span></header>` +
      DISCRETE_STATES.map(body).join("") +
      `</section>`
    );
  };

  const rows = flows
    .map(
      (t) =>
        `<tr data-transition="${esc(t.transition_id)}"><td>${esc(t.trigger_id)}</td><td>${esc(t.event)}</td>` +
        `<td>${t.condition ? esc(`${t.condition.key} == ${t.condition.equals}`) : "always"}</td>` +
        `<td>${esc(t.guards.join(", ") || "-")}</td><td>${esc(t.actions.map((a) => `${a.kind}:${a.target}`).join(", ") || "-")}</td>` +
        `<td>${t.next_state}</td></tr>`,
    )
    .join("");
  const model = JSON.stringify({ spec, diff }).replace(/</g, "\\u003c").replace(/\u2028/g, "\\u2028").replace(/\u2029/g, "\\u2029");
  const switches = DISCRETE_STATES.map((s) => `<button data-switch="${s}" aria-pressed="${s === "ready"}">${s}</button>`).join("");

  return [
    "<!doctype html>",
    '<html lang="en" data-state="ready"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">',
    `<title>${esc(spec.spatial.title)} wireframe</title><style>${STYLE}</style><!--wf:head--></head><body>`,
    `<nav class="wf-bar" aria-label="State switcher"><h1>${esc(spec.spatial.title)}</h1>${switches}<span class="wf-tag">${esc(spec.spatial.route_pattern)}</span></nav>`,
    "<!--wf:before-->",
    `<main class="wf-main">${spec.spatial.zones.map(zoneHtml).join("")}</main>`,
    `<section class="wf-flows"><strong>Transitions</strong><table><thead><tr><th>trigger</th><th>event</th><th>condition</th><th>guards</th><th>actions</th><th>next</th></tr></thead><tbody>${rows}</tbody></table></section>`,
    `<script type="application/json" id="wf-model">${model}</script>`,
    `<script>${SCRIPT}</script>`,
    "<!--wf:after-->",
    "</body></html>",
    "",
  ].join("\n");
}
