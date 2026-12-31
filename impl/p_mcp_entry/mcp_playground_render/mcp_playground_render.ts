/** Pure HTML, CSS, and client script of the Live Playground and the Phase I audit shell. */

import { DISCRETE_STATES } from "../../p_ssot/ssot_axiom_schema/ssot_axiom_schema";
import type { RenderResult } from "../../p_ssot/ssot_mcp_contract/ssot_mcp_contract";
import { PLAYGROUND_MAX_ROUNDS } from "../../p_ssot/ssot_run_state/ssot_run_state";
import type { IndexPageView, PlaygroundPageView } from "../mcp_playground_port/mcp_playground_port";

type Rendered = Extract<RenderResult, { ok: true }>;

const ESCAPES: { readonly [c: string]: string } = { "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" };
const esc = (s: string): string => s.replace(/[&<>"']/g, (c) => ESCAPES[c] ?? c);

const AUDIT_STYLE = `<link rel="icon" href="data:,">
<style>
body{display:grid;grid-template-columns:minmax(0,1fr) 320px;grid-template-rows:auto auto 1fr;min-height:100vh;align-items:start}
.wf-bar{grid-column:1/-1}
.wf-main{grid-column:1;grid-row:2}
.wf-flows{grid-column:1;grid-row:3}
#audit{grid-column:2;grid-row:2/4;position:sticky;top:56px;max-height:calc(100vh - 56px);overflow:auto;background:#fff;border-left:1px solid #999;padding:12px;font-size:13px;align-self:stretch}
#audit h2{font-size:13px;text-transform:uppercase;letter-spacing:.04em;margin:16px 0 6px;color:#555}
#audit h2:first-child{margin-top:0}
#audit label{display:flex;gap:6px;align-items:center;padding:2px 0;font-family:monospace;overflow-wrap:anywhere}
#audit dl{display:grid;grid-template-columns:auto 1fr;gap:2px 10px;margin:0}
#audit dt{color:#666;font-family:monospace;font-size:12px}
#audit dd{margin:0;overflow-wrap:anywhere}
#audit ul{margin:0;padding-left:18px;overflow-wrap:anywhere}
#audit .muted{color:#777}
#audit .stack{display:flex;flex-wrap:wrap;gap:4px}
#audit .stack button{font-size:12px;padding:2px 6px}
#outcome{white-space:pre-wrap;border:1px solid #ccc;padding:6px;background:#fafafa;min-height:32px}
.audit-selected{box-shadow:0 0 0 2px #000}
tr.audit-hit td{background:#ddd;font-weight:600}
body.audit-diff [data-diff=added]{outline:3px solid #1f8a3b;outline-offset:2px}
body.audit-diff [data-diff=changed]{outline:3px solid #d9a400;outline-offset:2px}
.swatch{display:inline-block;width:10px;height:10px;border:3px solid;margin-right:4px;vertical-align:middle}
#guard{border:2px solid #333;padding:16px;max-width:420px;font:14px/1.45 system-ui,sans-serif}
#guard::backdrop{background:rgba(0,0,0,.35)}
#guard h3{margin:0 0 8px;font-family:monospace}
#guard menu{display:flex;gap:8px;justify-content:flex-end;padding:0;margin:16px 0 0}
@media(max-width:800px){body{display:block}#audit{position:static;max-height:none;border-left:0;border-top:1px solid #999}}
</style>`;

const AUDIT_SHELL = `<aside id="audit" aria-label="Audit panel">
<h2>Source</h2><div id="audit-source">%%SOURCE%%</div>
<h2>Conditions</h2><div id="conditions"></div>
<h2>Other triggers</h2><div id="orphans" class="stack"></div>
<h2>Outcome</h2><div id="outcome" role="status">Click a control to fire its transition.</div>
<h2>Inspector</h2><div id="inspector" class="muted">Select a field or control.</div>
<h2>Diff</h2><div id="diff"></div>
</aside>
<dialog id="guard" aria-labelledby="guard-title"><h3 id="guard-title"></h3><p id="guard-body"></p>
<menu><button id="guard-cancel">Cancel</button><button id="guard-ok">Proceed</button></menu></dialog>`;

const AUDIT_SCRIPT = String.raw`<script>
(function(){
  var model=JSON.parse(document.getElementById('wf-model').textContent);
  var spec=model.spec, diff=model.diff, flows=spec.transitions.transitions;
  var GUARDS={confirm_dialog:'Confirm this action before it runs.',impact_preview:'Review the impact of this change before it runs.',self_lockout_simulate:'Simulate whether this policy locks you out before applying it.'};
  var PASSIVE={singleflight_cooldown:'singleflight cooldown applied'};
  var conds=new Map(), forced=new Map();
  function $(id){return document.getElementById(id);}
  function el(tag,text,cls){var n=document.createElement(tag);if(text!==undefined)n.textContent=text;if(cls)n.className=cls;return n;}
  function toggle(parent,label,store,key,init){
    var l=el('label'),c=el('input');c.type='checkbox';c.checked=init;c.setAttribute('data-cond',key);
    store.set(key,init);c.addEventListener('change',function(){store.set(key,c.checked);});
    l.appendChild(c);l.appendChild(document.createTextNode(label));parent.appendChild(l);
  }
  function of(trigger){return flows.filter(function(t){return t.trigger_id===trigger;});}
  function events(trigger){var out=[];of(trigger).forEach(function(t){if(out.indexOf(t.event)<0)out.push(t.event);});return out;}
  var box=$('conditions');
  flows.forEach(function(t){if(t.condition&&!conds.has(t.condition.key))toggle(box,t.condition.key,conds,t.condition.key,false);});
  flows.forEach(function(t){if(events(t.trigger_id).indexOf(t.event)>0&&!forced.has(t.event))toggle(box,'simulate '+t.event,forced,t.event,false);});
  if(!box.firstChild)box.appendChild(el('div','No conditional transitions.','muted'));
  var bound=new Set();
  spec.spatial.zones.forEach(function(z){z.elements.forEach(function(e){if(e.trigger_id)bound.add(e.trigger_id);});});
  spec.discrete_states.zones.forEach(function(z){Object.keys(z.states).forEach(function(s){var c=z.states[s].primary_cta;if(c)bound.add(c.trigger_id);});});
  var orphans=$('orphans'),seen=new Set();
  flows.forEach(function(t){
    if(bound.has(t.trigger_id)||seen.has(t.trigger_id))return;seen.add(t.trigger_id);
    var b=el('button',t.trigger_id);b.setAttribute('data-trigger',t.trigger_id);orphans.appendChild(b);
  });
  if(!orphans.firstChild)orphans.appendChild(el('div','None.','muted'));
  function acts(t){return t.actions.map(function(a){return a.kind+' '+a.target;}).join(', ')||'no action';}
  function say(s){$('outcome').textContent=s;}
  function finish(t){
    var notes=t.guards.filter(function(g){return PASSIVE[g];}).map(function(g){return PASSIVE[g];});
    var links=(spec.navigation.outbound_shortcuts||[]).filter(function(s){return s.trigger_id===t.trigger_id;}).map(function(s){return 'shortcut: '+s.label+' -> '+s.target_route;});
    say([t.event+' on '+t.trigger_id,acts(t),'next: '+t.next_state].concat(notes,links).join('\n'));
    if(t.next_state!=='unchanged')document.dispatchEvent(new CustomEvent('wf:state',{detail:t.next_state}));
  }
  var pending=null;
  function step(){
    var g=pending.guards.shift();
    if(g===undefined){var t=pending.t;pending=null;$('guard').close();finish(t);return;}
    pending.current=g;
    $('guard').setAttribute('data-guard',g);
    $('guard-title').textContent=g;
    $('guard-body').textContent=(GUARDS[g]||'Guard '+g+' must pass.')+' ('+pending.t.event+' on '+pending.t.trigger_id+': '+acts(pending.t)+')';
    say('Blocked by '+g);
    if(!$('guard').open)$('guard').showModal();
  }
  function cancel(){if(pending){say('Cancelled at '+pending.current);pending=null;}$('guard').close();}
  $('guard-ok').addEventListener('click',function(){if(pending)step();});
  $('guard-cancel').addEventListener('click',cancel);
  $('guard').addEventListener('cancel',function(e){e.preventDefault();cancel();});
  function fire(trigger,event){
    var evs=events(trigger);
    var ev=event||evs.filter(function(e){return forced.get(e);})[0]||evs[0];
    var t=of(trigger).filter(function(x){return x.event===ev&&(!x.condition||conds.get(x.condition.key)===x.condition.equals);})[0];
    document.querySelectorAll('tr.audit-hit').forEach(function(r){r.classList.remove('audit-hit');});
    if(!t){say('No transition for '+trigger+(ev?' on '+ev:'')+' under the current conditions.');return;}
    document.querySelectorAll('[data-transition]').forEach(function(r){if(r.getAttribute('data-transition')===t.transition_id)r.classList.add('audit-hit');});
    pending={t:t,guards:t.guards.filter(function(g){return !PASSIVE[g];})};
    step();
  }
  function inspect(n){
    document.querySelectorAll('.audit-selected').forEach(function(x){x.classList.remove('audit-selected');});
    n.classList.add('audit-selected');
    var key=n.getAttribute('data-field'),trig=n.getAttribute('data-trigger'),cap=n.getAttribute('data-cap');
    var f=spec.dictionary.fields.filter(function(x){return x.field_key===key;})[0];
    var rows=[['element',n.getAttribute('data-element')||n.textContent],['zone',n.closest('.wf-zone')?n.closest('.wf-zone').getAttribute('data-zone'):'-']];
    if(f){
      rows.push(['field_key',f.field_key],['access_mode',f.access_mode],['cap_code',f.cap_code],['deny_behavior',f.deny_behavior||'-'],['fallback_display',f.fallback_display],
        ['validation',f.validation_rule?f.validation_rule.kind+': '+f.validation_rule.constraint:'-']);
      if(f.denied_background_requests!==undefined)rows.push(['denied requests',String(f.denied_background_requests)]);
      if(f.optimistic_lock_key)rows.push(['lock key',f.optimistic_lock_key]);
    } else rows.push(['field_key','-'],['cap_code',cap||'-']);
    if(trig){
      rows.push(['trigger',trig]);
      of(trig).forEach(function(t){rows.push([t.event,(t.condition?t.condition.key+' == '+t.condition.equals+': ':'')+(t.guards.length?'['+t.guards.join(', ')+'] ':'')+acts(t)+' -> '+t.next_state]);});
    }
    var d=n.getAttribute('data-diff');if(d)rows.push(['diff',d]);
    var dl=el('dl');rows.forEach(function(r){dl.appendChild(el('dt',r[0]));dl.appendChild(el('dd',r[1]));});
    var p=$('inspector');p.className='';p.replaceChildren(dl);
  }
  document.addEventListener('click',function(e){
    var n=e.target.closest('.wf-el,[data-trigger]');
    if(!n)return;
    inspect(n);
    var trig=n.getAttribute('data-trigger');
    if(trig)fire(trig);
  });
  document.addEventListener('keydown',function(e){
    if(e.key==='Escape'&&!$('guard').open){var t=flows.filter(function(x){return x.event==='escape_key';})[0];if(t){e.preventDefault();fire(t.trigger_id,'escape_key');}}
    else if((e.key==='Enter'||e.key===' ')&&e.target.classList&&e.target.classList.contains('wf-el')){e.preventDefault();e.target.click();}
  });
  var dp=$('diff');
  if(!diff){dp.appendChild(el('div','No base version to compare.','muted'));}
  else{
    document.body.classList.add('audit-diff');
    var l=el('label'),c=el('input');c.type='checkbox';c.checked=true;c.id='diff-toggle';
    c.addEventListener('change',function(){document.body.classList.toggle('audit-diff',c.checked);});
    l.appendChild(c);l.appendChild(document.createTextNode('highlight changes'));dp.appendChild(l);
    [['added',diff.added_ids,'#1f8a3b'],['changed',diff.changed_ids,'#d9a400'],['removed',diff.removed_ids,'#888']].forEach(function(g){
      var h=el('div'),s=el('span','','swatch');s.style.borderColor=g[2];h.appendChild(s);h.appendChild(document.createTextNode(g[0]+' ('+g[1].length+')'));dp.appendChild(h);
      var ul=el('ul');g[1].forEach(function(id){ul.appendChild(el('li',id));});if(g[1].length)dp.appendChild(ul);
    });
    var det=el('details'),ul2=el('ul');det.appendChild(el('summary',diff.entries.length+' entries'));
    diff.entries.forEach(function(x){ul2.appendChild(el('li',x.op+' '+x.json_path));});det.appendChild(ul2);dp.appendChild(det);
  }
})();
</script>`;

function inject(html: string, marker: string, content: string): string {
  if (!html.includes(marker)) throw new Error(`Wireframe is missing marker ${marker}.`);
  return html.replace(marker, () => content);
}

export function wrapWireframe(r: Rendered): string {
  const source = esc(r.candidate_id ? `${r.source} ${r.candidate_id}` : r.source);
  const withHead = inject(r.html, "<!--wf:head-->", AUDIT_STYLE);
  return inject(withHead, "<!--wf:after-->", AUDIT_SHELL.replace("%%SOURCE%%", () => source) + AUDIT_SCRIPT);
}

export const PLAYGROUND_CSS = `body{margin:0;font:14px/1.45 system-ui,sans-serif;color:#222;background:#f4f4f4}
header{padding:10px 16px;background:#222;color:#fff}
main{display:grid;grid-template-columns:260px minmax(0,1fr) 300px;gap:12px;padding:12px;min-height:calc(100vh - 48px)}
section{background:#fff;border:1px solid #bbb;padding:10px;overflow:auto}
h1,h2{margin:0 0 8px;font-size:14px;text-transform:uppercase;letter-spacing:.04em}
label{display:block;margin:8px 0 2px}
input,textarea,button,select{font:inherit}
textarea{width:100%;min-height:72px}
button{margin:8px 6px 0 0}
.pills{display:flex;flex-wrap:wrap;gap:6px;margin:8px 0}
.pills button{margin:0}
.lamp{font-family:monospace}
.banner{min-height:20px;margin-top:8px}
.canvas{min-height:240px;border:1px dashed #999;padding:8px}
.zone{border:1px solid #ccc;margin:6px 0;padding:6px}
.zone.added{outline:3px solid #1f8a3b}
.zone.changed{outline:3px solid #d9a400}
.zone.removed{outline:3px dashed #c00}
.zone.hit{box-shadow:0 0 0 2px #000}
.ghost{opacity:.55}
iframe{width:100%;min-height:360px;border:1px solid #999;background:#fff}
.muted{color:#666}
ul{margin:0;padding-left:18px}
dialog{border:2px solid #333;padding:16px}
@media(max-width:960px){main{grid-template-columns:1fr}}
`;

export const PLAYGROUND_JS = `(function(){
  var STATES=${JSON.stringify(DISCRETE_STATES)};
  var root=document.querySelector("[data-page-id]");
  var pageId=root?root.getAttribute("data-page-id")||"":"";
  var ATTR={"data-zone":1,"data-round":1,"data-state":1,"aria-pressed":1,"title":1};
  var cache={}, follow=true, selected=0, state=STATES[2], run=null, es=null, dirty=false, syncing=false, timer=null;
  function $(id){return document.getElementById(id);}
  function setAttr(n,k,v){if(ATTR[k])n.setAttribute(k,String(v));}
  function el(tag,text){var n=document.createElement(tag);if(text!==undefined)n.textContent=text;return n;}
  function clear(n){while(n.firstChild)n.removeChild(n.firstChild);}
  function keyOf(r){return r.round+"|"+r.run_id+"|"+r.timestamp;}
  function json(url,opt){return fetch(url,opt).then(function(r){return r.json().then(function(b){return {ok:r.ok,status:r.status,body:b};});});}
  function banner(s){$("banner").textContent=s;}
  function driverLabel(d){return d==="cursor_external"?"Cursor-as-Brain External":d==="api_mock_sync"?"API/Mock Sync":d?"API/Mock Async":"-";}
  function findZone(id){
    var nodes=document.querySelectorAll("[data-zone]");
    for(var i=0;i<nodes.length;i++){if(nodes[i].getAttribute("data-zone")===id)return nodes[i];}
    return null;
  }
  function paintCanvas(round){
    var box=$("canvas");clear(box);
    var spec=round&&round.spec;
    var zones=spec&&spec.spatial&&spec.spatial.zones;
    if(!zones||!zones.length){box.appendChild(el("div","Incomplete spec for this round."));box.className="canvas muted";return;}
    box.className="canvas";
    var diff=round.round_diff||{added_ids:[],changed_ids:[],removed_ids:[]};
    zones.forEach(function(z){
      var card=el("section");card.className="zone";setAttr(card,"data-zone",z.zone_id||"");
      var zid="zone:"+(z.zone_id||"");
      if(diff.added_ids.indexOf(zid)>=0)card.className+=" added";
      if(diff.changed_ids.indexOf(zid)>=0)card.className+=" changed";
      card.appendChild(el("h2",z.label||z.zone_id||"zone"));
      (z.elements||[]).forEach(function(e){
        var row=el("div",e.label||e.element_id||"");
        var eid="element:"+(z.zone_id||"")+"/"+(e.element_id||"");
        if(diff.added_ids.indexOf(eid)>=0)row.className="added";
        if(diff.changed_ids.indexOf(eid)>=0)row.className="changed";
        card.appendChild(row);
      });
      box.appendChild(card);
    });
    (diff.removed_ids||[]).forEach(function(id){
      var g=el("div",id);g.className="zone removed ghost";box.appendChild(g);
    });
  }
  function paintLists(round){
    var gaps=$("gaps"), viol=$("violations");clear(gaps);clear(viol);
    ((round&&round.gaps)||[]).forEach(function(g){gaps.appendChild(el("li",(g.kind||"")+" "+(g.description||"")));});
    ((round&&round.violations)||[]).forEach(function(v){
      var li=el("li",(v.rule_id||"")+" "+(v.json_path||"")+" "+(v.message||""));
      li.addEventListener("click",function(){
        var path=String(v.json_path||"");
        var m=/zone_id=([^\\]]+)/.exec(path)||/zones\\.([A-Za-z0-9_-]+)/.exec(path);
        var node=m?findZone(m[1]):null;
        if(!node){var all=document.querySelectorAll("[data-zone]");for(var i=0;i<all.length;i++){if(path.indexOf(all[i].getAttribute("data-zone")||"___")>=0){node=all[i];break;}}}
        if(node){node.className=node.className.replace(/\\bhit\\b/g,"")+" hit";node.scrollIntoView({block:"nearest"});}
      });
      viol.appendChild(li);
    });
    $("diffsum").textContent=round&&round.round_diff?("+"+round.round_diff.added_ids.length+" ~"+round.round_diff.changed_ids.length+" -"+round.round_diff.removed_ids.length):"No diff.";
  }
  function paintPills(manifest){
    var box=$("pills");clear(box);
    ((manifest&&manifest.rounds)||[]).forEach(function(r){
      var b=el("button","R"+r.round+": "+(r.converged?"PASS":r.violation_count+" violations"));
      setAttr(b,"data-round",r.round);setAttr(b,"aria-pressed",r.round===selected?"true":"false");
      b.addEventListener("click",function(){follow=false;$("follow").checked=false;selected=r.round;sync();});
      box.appendChild(b);
    });
  }
  function showRound(n){
    var round=cache[n];
    paintCanvas(round);paintLists(round);
    $("iframe-wrap").hidden=!!round;
  }
  function applyRun(body){
    run=body&&body.run?body.run:null;
    $("driver").textContent=driverLabel(run&&run.driver_source);
    $("lamp").textContent=run?run.stage:"-";
    $("tokens").textContent=run?String(run.tokens_used):"0";
    var terminal=run&&(run.status==="AWAITING_HUMAN_SIGNOFF"||run.status==="COMPLETED");
    $("resume").disabled=!run||terminal||run.driver_source==="cursor_external";
    banner(run?run.status:"Idle");
  }
  function sync(){
    if(syncing){dirty=true;return;}
    if(!pageId)return;
    syncing=true;
    json("/api/playground/preview/"+pageId+"/manifest").then(function(res){
      if(!res.ok){$("iframe-wrap").hidden=false;paintPills(null);showRound(0);return;}
      var man=res.body;paintPills(man);
      var rounds=man.rounds||[];
      var latest=man.latest_round|| (rounds.length?rounds[rounds.length-1].round:0);
      if(follow||!selected)selected=latest;
      var pending=rounds.filter(function(r){return !cache[r.round]||keyOf(cache[r.round])!== (r.round+"|"+r.run_id+"|"+r.timestamp);});
      return Promise.all(pending.map(function(r){return json("/api/playground/preview/"+pageId+"/rounds/"+r.round).then(function(x){if(x.ok)cache[r.round]=x.body;});})).then(function(){
        showRound(selected);
        var rid=rounds.length?rounds[rounds.length-1].run_id:null;
        if(rid)return json("/api/playground/runs/"+rid).then(function(x){if(x.ok)applyRun(x.body);});
      });
    }).catch(function(){banner("Manifest unavailable.");}).then(function(){
      syncing=false;if(dirty){dirty=false;sync();}
    });
  }
  function openEs(){
    if(!pageId||document.hidden)return;
    if(es)es.close();
    es=new EventSource("/api/playground/preview/"+pageId+"/events");
    es.addEventListener("round_updated",function(){sync();});
    es.onerror=function(){if(es){es.close();es=null;}};
  }
  function tick(){
    if(!pageId)return;
    if(!es)sync();
    if(run&&run.status==="RUNNING")json("/api/playground/runs/"+run.run_id).then(function(x){if(x.ok)applyRun(x.body);sync();});
  }
  $("states").textContent="";
  STATES.forEach(function(s){
    var b=el("button",s);setAttr(b,"data-state",s);
    b.addEventListener("click",function(){state=s;banner("State "+state);});
    $("states").appendChild(b);
  });
  $("follow").addEventListener("change",function(){follow=$("follow").checked;if(follow)sync();});
  $("run").addEventListener("click",function(){
    var id=$("page").value||pageId;
    json("/api/playground/runs",{method:"POST",headers:{"content-type":"application/json"},body:JSON.stringify({page_id:id,user_story:$("story").value,max_rounds:Number($("rounds").value)||3})}).then(function(x){
      if(!x.ok){banner((x.body&&x.body.error&&x.body.error.code)||"Run failed");return;}
      pageId=id;root.setAttribute("data-page-id",id);applyRun({run:x.body});sync();
    });
  });
  $("resume").addEventListener("click",function(){
    if(!run)return;
    json("/api/playground/runs/"+run.run_id+"/resume",{method:"POST",headers:{"content-type":"application/json"},body:"{}"}).then(function(x){
      if(!x.ok){banner((x.body&&x.body.error&&x.body.error.code)||"Resume failed");return;}
      applyRun(x.body);sync();
    });
  });
  $("guard-open").addEventListener("click",function(){$("guard").showModal();});
  $("guard-ok").addEventListener("click",function(){$("guard").close();});
  document.addEventListener("visibilitychange",function(){if(document.hidden){if(es){es.close();es=null;}}else openEs();});
  if(pageId){$("page").value=pageId;$("iframe").setAttribute("src","/preview/"+pageId+"?view=auto");}
  $("iframe-wrap").hidden=root&&root.getAttribute("data-has-rounds")==="1";
  openEs();sync();
  timer=setInterval(tick,1500);
})();
`;

export function renderIndexPage(view: IndexPageView): string {
  const items = view.page_ids.map((id) => `<li><a href="/preview/${esc(id)}">${esc(id)}</a></li>`).join("");
  return `<!doctype html><html lang="en"><head><meta charset="utf-8"><title>antitrash-spec</title><link rel="stylesheet" href="/assets/playground.css"></head><body><header><h1>Pages</h1></header><main><section><p><a href="/playground">Open Live Playground</a></p><ul>${items}</ul></section></main></body></html>`;
}

export function renderPlaygroundPage(view: PlaygroundPageView): string {
  const page = view.page_id ? esc(view.page_id) : "";
  const rounds = view.has_rounds ? "1" : "0";
  return `<!doctype html><html lang="en"><head><meta charset="utf-8"><title>Live Playground</title><link rel="stylesheet" href="/assets/playground.css"></head>
<body data-page-id="${page}" data-has-rounds="${rounds}">
<header><h1>Live Playground</h1></header>
<main>
<section>
<h2>Run</h2>
<label for="page">page_id</label><input id="page" value="${page}">
<label for="story">user_story</label><textarea id="story"></textarea>
<label for="rounds">max_rounds</label><input id="rounds" type="number" min="1" max="${PLAYGROUND_MAX_ROUNDS}" value="3">
<button id="run" type="button">Run (API/Mock)</button>
<button id="resume" type="button" disabled>Resume</button>
<p>Driver <span id="driver" class="muted">-</span></p>
<p class="lamp">Stage <span id="lamp">-</span></p>
<p>Tokens <span id="tokens">0</span></p>
<p id="banner" class="banner" role="status">Idle</p>
</section>
<section>
<h2>Canvas</h2>
<div id="pills" class="pills"></div>
<label><input id="follow" type="checkbox" checked> Follow Latest</label>
<div id="states" class="pills"></div>
<label><input id="cond" type="checkbox"> Condition</label>
<button id="guard-open" type="button">Guard</button>
<div id="iframe-wrap"><iframe id="iframe" sandbox="allow-scripts" title="Audit shell"></iframe></div>
<div id="canvas" class="canvas muted">No rounds yet.</div>
</section>
<section>
<h2>Gaps</h2><ul id="gaps"></ul>
<h2>Violations</h2><ul id="violations"></ul>
<h2>Inspector</h2><p id="inspector" class="muted">Select a violation to highlight its zone.</p>
<h2>Diff</h2><p id="diffsum" class="muted">No diff.</p>
</section>
</main>
<dialog id="guard"><p>Interactive guard preview.</p><button id="guard-ok" type="button">Close</button></dialog>
<script src="/assets/playground.js"></script>
</body></html>`;
}
