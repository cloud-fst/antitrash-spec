/** Loopback Live Playground server: routing, guards, and SSE. */

import { existsSync, mkdirSync, readdirSync, readFileSync, statSync, writeFileSync } from "node:fs";
import { join } from "node:path";
import { z } from "zod";
import { forwardGetRun, forwardResumeRun, forwardStartRun } from "../../connectors/p_conn_mcp_entry_orchestrator/mcp_orch_forward/mcp_orch_forward";
import { forwardGetPageList, forwardRenderWireframe } from "../../connectors/p_conn_mcp_entry_spec_core/mcp_core_forward/mcp_core_forward";
import type { EntryContext, Failure, RenderCall, RenderResult } from "../../p_ssot/ssot_mcp_contract/ssot_mcp_contract";
import { PLAYGROUND_MAX_ROUNDS, SAFE_ID_PATTERN, type RoundManifest } from "../../p_ssot/ssot_run_state/ssot_run_state";
import type { RoundUpdatedEvent } from "../mcp_playground_port/mcp_playground_port";
import { PLAYGROUND_CSS, PLAYGROUND_JS, renderIndexPage, renderPlaygroundPage, wrapWireframe } from "../mcp_playground_render/mcp_playground_render";

export class PreviewPortError extends Error {
  constructor(message: string) {
    super(message);
    this.name = "PreviewPortError";
  }
}

export type PreviewServer = { readonly port: number; readonly origin: string; readonly stop: () => void };
type Rendered = Extract<RenderResult, { ok: true }>;
type View = RenderCall["view"] | "inline";
type Handler = (ctx: EntryContext, req: Request, url: URL, bound: number, params: readonly string[]) => Response | Promise<Response>;

const HOST = "127.0.0.1";
const PAGE_ID = new RegExp(SAFE_ID_PATTERN);
const ROUND = /^[1-9]\d{0,2}$/;
const BODY_CAP = 262144;
const POLL_MS = 400;
const PING_TICKS = 38;
const CSP_P1 = "default-src 'self'; script-src 'self'; style-src 'self'; connect-src 'self'; img-src 'self' data:; frame-src 'self'; object-src 'none'; base-uri 'none'; form-action 'none'; frame-ancestors 'none'";
const CSP_P2 = "sandbox allow-scripts; default-src 'none'; script-src 'unsafe-inline'; style-src 'unsafe-inline'; img-src data:; connect-src 'none'; object-src 'none'; base-uri 'none'; form-action 'none'; frame-ancestors 'self'";

const NOSNIFF = { "x-content-type-options": "nosniff" };
const htmlP1 = (body: string, status = 200) => new Response(body, { status, headers: { ...NOSNIFF, "content-type": "text/html; charset=utf-8", "cache-control": "no-store", "content-security-policy": CSP_P1 } });
const htmlP2 = (body: string, status = 200) => new Response(body, { status, headers: { ...NOSNIFF, "content-type": "text/html; charset=utf-8", "cache-control": "no-store", "content-security-policy": CSP_P2 } });
const json = (body: unknown, status = 200) => new Response(JSON.stringify(body), { status, headers: { ...NOSNIFF, "content-type": "application/json; charset=utf-8", "cache-control": "no-store" } });
const asset = (body: string, type: string) => new Response(body, { status: 200, headers: { ...NOSNIFF, "content-type": type, "cache-control": "no-store" } });
const plain = (body: string, status: number) => new Response(body, { status, headers: { ...NOSNIFF, "content-type": "text/plain; charset=utf-8" } });

const STATUS: { readonly [code: string]: number } = {
  ERR_RUN_ALREADY_ACTIVE: 409,
  ERR_RUN_DRIVER_MISMATCH: 409,
  ERR_CONCURRENCY_LIMIT: 429,
  RUN_NOT_FOUND: 404,
  PAGE_NOT_FOUND: 404,
  CANDIDATE_NOT_FOUND: 404,
  INVALID_PAGE_ID: 400,
  INVALID_RUN_ID: 400,
  ERR_RUN_TERMINAL: 400,
  ERR_RESUME_LIMIT_EXCEEDED: 400,
  ERR_BUDGET_EXHAUSTED: 400,
  INVALID_TOKEN_BUDGET: 400,
  INVALID_MAX_ROUNDS: 400,
};

const failStatus = (code: string): number => STATUS[code] ?? 500;
const asFail = (error: Failure) => json({ ok: false, error }, failStatus(error.code));

function hostOk(req: Request, bound: number): boolean {
  const raw = req.headers.get("host") ?? "";
  const cut = raw.lastIndexOf(":");
  const name = cut === -1 ? raw : raw.slice(0, cut);
  const port = cut === -1 ? "" : raw.slice(cut + 1);
  if (name !== "127.0.0.1" && name !== "localhost") return false;
  return port === "" || port === String(bound);
}

function originOk(req: Request, bound: number): boolean {
  const origin = req.headers.get("origin");
  return origin === `http://127.0.0.1:${bound}` || origin === `http://localhost:${bound}`;
}

function mediaType(req: Request): string {
  return (req.headers.get("content-type") ?? "").split(";")[0]!.trim().toLowerCase();
}

const runBody = z.strictObject({
  page_id: z.string().regex(PAGE_ID),
  user_story: z.string().min(1),
  domain_packs: z.array(z.string().min(1)).optional(),
  max_rounds: z.number().int().min(1).max(PLAYGROUND_MAX_ROUNDS).optional(),
  reference_artifacts: z.array(z.unknown()).optional(),
});

const snapshot = (ctx: EntryContext, pageId: string, inline: boolean) => join(ctx.preview_dir, `${pageId}${inline ? ".inline" : ""}.html`);

export function publishPreview(ctx: EntryContext, r: Rendered, view: RenderCall["view"]): { path: string; url: string } {
  const inline = r.source === "inline";
  const path = snapshot(ctx, r.page_id, inline);
  mkdirSync(ctx.preview_dir, { recursive: true });
  writeFileSync(path, wrapWireframe(r));
  const query = inline ? "?view=inline" : view === "auto" ? "" : `?view=${view}`;
  return { path, url: `${ctx.preview_origin}/preview/${r.page_id}${query}` };
}

const stored = (view: RenderCall["view"]) => (ctx: EntryContext, _req: Request, _url: URL, _bound: number, params: readonly string[]) => {
  const pageId = params[0]!;
  if (!PAGE_ID.test(pageId)) return plain("INVALID_PAGE_ID", 400);
  const r = forwardRenderWireframe({ store_dir: ctx.paths.store_dir, page_id: pageId, spec: null, view });
  return r.ok ? htmlP2(wrapWireframe(r)) : plain(`${r.code}: ${r.message}`, STATUS[r.code] ?? 500);
};

const VIEWS: { readonly [V in View]: (ctx: EntryContext, req: Request, url: URL, bound: number, params: readonly string[]) => Response } = {
  auto: stored("auto"),
  committed: stored("committed"),
  candidate: stored("candidate"),
  inline: (ctx, _req, _url, _bound, params) => {
    const pageId = params[0]!;
    if (!PAGE_ID.test(pageId)) return plain("INVALID_PAGE_ID", 400);
    const path = snapshot(ctx, pageId, true);
    return existsSync(path) ? htmlP2(readFileSync(path, "utf8")) : plain(`No inline render for ${pageId}.`, 404);
  },
};

function knownPages(ctx: EntryContext): string[] {
  const ids = new Set(forwardGetPageList(ctx.paths.store_dir).page_ids);
  if (existsSync(ctx.preview_dir)) {
    for (const name of readdirSync(ctx.preview_dir)) {
      if (PAGE_ID.test(name) && existsSync(join(ctx.preview_dir, name, "manifest.json"))) ids.add(name);
    }
  }
  return [...ids].sort();
}

function readManifest(ctx: EntryContext, pageId: string): RoundManifest | "missing" | "corrupt" {
  const path = join(ctx.preview_dir, pageId, "manifest.json");
  if (!existsSync(path)) return "missing";
  try {
    const parsed = JSON.parse(readFileSync(path, "utf8")) as RoundManifest;
    if (!parsed || !Array.isArray(parsed.rounds)) return "corrupt";
    return parsed;
  } catch {
    return "corrupt";
  }
}

function signatureOf(path: string): string {
  try {
    const st = statSync(path);
    return `${st.ino}:${st.mtimeMs}:${st.size}`;
  } catch {
    return "";
  }
}

type Watch = { timer: ReturnType<typeof setInterval>; subscribers: Set<ReadableStreamDefaultController<Uint8Array>>; signature: string; ticks: number };

export function startPreviewServer(ctx: EntryContext): PreviewServer {
  const watches = new Map<string, Watch>();
  const encoder = new TextEncoder();
  let bound = ctx.preview_port;

  const frame = (event: RoundUpdatedEvent): Uint8Array => encoder.encode(`event: round_updated\ndata: ${JSON.stringify(event)}\n\n`);

  function payload(pageId: string, man: RoundManifest | "missing" | "corrupt"): RoundUpdatedEvent | null {
    if (man === "corrupt") return null;
    if (man === "missing") return { page_id: pageId, updated_at: "", latest_round: null };
    return { page_id: pageId, updated_at: man.updated_at, latest_round: man.latest_round ?? (man.rounds.at(-1)?.round ?? null), ...(man.driver_source ? { driver_source: man.driver_source } : {}) };
  }

  function emit(pageId: string, watch: Watch): void {
    const man = readManifest(ctx, pageId);
    const event = payload(pageId, man);
    if (!event) return;
    const bytes = frame(event);
    for (const sub of [...watch.subscribers]) {
      try {
        sub.enqueue(bytes);
      } catch {
        watch.subscribers.delete(sub);
      }
    }
  }

  function drop(pageId: string, sub: ReadableStreamDefaultController<Uint8Array>): void {
    const watch = watches.get(pageId);
    if (!watch) return;
    watch.subscribers.delete(sub);
    if (watch.subscribers.size === 0) {
      clearInterval(watch.timer);
      watches.delete(pageId);
    }
  }

  function subscribe(pageId: string, sub: ReadableStreamDefaultController<Uint8Array>): void {
    let watch = watches.get(pageId);
    if (!watch) {
      const path = join(ctx.preview_dir, pageId, "manifest.json");
      watch = { timer: setInterval(() => tick(pageId), POLL_MS), subscribers: new Set(), signature: signatureOf(path), ticks: 0 };
      watches.set(pageId, watch);
    }
    watch.subscribers.add(sub);
    const man = readManifest(ctx, pageId);
    const event = payload(pageId, man);
    if (event && man !== "missing") {
      try {
        sub.enqueue(frame(event));
      } catch {
        drop(pageId, sub);
      }
    }
  }

  function tick(pageId: string): void {
    const watch = watches.get(pageId);
    if (!watch) return;
    watch.ticks += 1;
    const path = join(ctx.preview_dir, pageId, "manifest.json");
    const next = signatureOf(path);
    if (next !== watch.signature) {
      watch.signature = next;
      emit(pageId, watch);
    }
    if (watch.ticks % PING_TICKS === 0) {
      const ping = encoder.encode(": ping\n\n");
      for (const sub of [...watch.subscribers]) {
        try {
          sub.enqueue(ping);
        } catch {
          drop(pageId, sub);
        }
      }
    }
  }

  async function readBody(req: Request): Promise<unknown | Response> {
    const buf = new Uint8Array(await req.arrayBuffer());
    if (buf.byteLength > BODY_CAP) return json({ ok: false, code: "PAYLOAD_TOO_LARGE", message: "Body exceeds 256 KB." }, 413);
    try {
      return JSON.parse(new TextDecoder().decode(buf)) as unknown;
    } catch {
      return json({ ok: false, code: "INVALID_JSON", message: "Body is not valid JSON." }, 400);
    }
  }

  const routes: readonly { readonly method: string; readonly pattern: RegExp; readonly handler: Handler; readonly mutate?: boolean }[] = [
    { method: "GET", pattern: /^\/$/, handler: (c) => htmlP1(renderIndexPage({ page_ids: knownPages(c) })) },
    { method: "GET", pattern: /^\/playground$/, handler: () => htmlP1(renderPlaygroundPage({ page_id: null, has_rounds: false })) },
    {
      method: "GET",
      pattern: /^\/preview\/([^/]+)$/,
      handler: (c, _req, url, _bound, params) => {
        const pageId = params[0]!;
        if (!PAGE_ID.test(pageId)) return plain("INVALID_PAGE_ID", 400);
        const view = url.searchParams.get("view");
        if (view !== null) {
          if (!Object.hasOwn(VIEWS, view)) return plain(`Unknown view ${view}.`, 400);
          return VIEWS[view as View](c, _req, url, _bound, params);
        }
        const man = readManifest(c, pageId);
        if (man === "corrupt") return json({ ok: false, code: "MANIFEST_CORRUPT", message: "Manifest is corrupt." }, 500);
        return htmlP1(renderPlaygroundPage({ page_id: pageId, has_rounds: man !== "missing" && man.rounds.length > 0 }));
      },
    },
    { method: "GET", pattern: /^\/assets\/playground\.js$/, handler: () => asset(PLAYGROUND_JS, "text/javascript; charset=utf-8") },
    { method: "GET", pattern: /^\/assets\/playground\.css$/, handler: () => asset(PLAYGROUND_CSS, "text/css; charset=utf-8") },
    {
      method: "POST",
      pattern: /^\/api\/playground\/runs$/,
      mutate: true,
      handler: async (c, req) => {
        const body = await readBody(req);
        if (body instanceof Response) return body;
        const parsed = runBody.safeParse(body);
        if (!parsed.success) return json({ ok: false, code: "INVALID_INPUT", message: parsed.error.message }, 400);
        const started = await forwardStartRun({
          request: {
            page_id: parsed.data.page_id,
            user_story: parsed.data.user_story,
            max_rounds: parsed.data.max_rounds ?? 3,
            reference_artifacts: [],
            domain_packs: parsed.data.domain_packs,
            mode: "async",
          },
          paths: c.paths,
          runs_dir: c.runs_dir ?? c.paths.runs_dir ?? "var/runs",
          preview_dir: c.preview_dir,
          mode: "async",
        });
        if (!started.ok) return asFail(started.error);
        return json({ ok: true, run_id: started.run.run_id, page_id: started.run.page_id, status: started.run.status, preview_url: `${c.preview_origin || `http://${HOST}:${bound}`}/preview/${started.run.page_id}` }, 202);
      },
    },
    {
      method: "GET",
      pattern: /^\/api\/playground\/runs\/([^/]+)$/,
      handler: (c, _req, _url, _bound, params) => {
        const runId = params[0]!;
        if (!PAGE_ID.test(runId)) return json({ ok: false, code: "INVALID_RUN_ID", message: "run_id is invalid." }, 400);
        const got = forwardGetRun({ runs_dir: c.runs_dir ?? c.paths.runs_dir ?? "var/runs", run_id: runId });
        return got.ok ? json({ ok: true, run: got.run }) : asFail(got.error);
      },
    },
    {
      method: "POST",
      pattern: /^\/api\/playground\/runs\/([^/]+)\/resume$/,
      mutate: true,
      handler: async (c, req, _url, _bound, params) => {
        const runId = params[0]!;
        if (!PAGE_ID.test(runId)) return json({ ok: false, code: "INVALID_RUN_ID", message: "run_id is invalid." }, 400);
        const body = await readBody(req);
        if (body instanceof Response) return body;
        const resumed = await forwardResumeRun({
          runs_dir: c.runs_dir ?? c.paths.runs_dir ?? "var/runs",
          preview_dir: c.preview_dir,
          paths: c.paths,
          run_id: runId,
          mode: "async",
        });
        return resumed.ok ? json({ ok: true, run: resumed.run }) : asFail(resumed.error);
      },
    },
    {
      method: "GET",
      pattern: /^\/api\/playground\/preview\/([^/]+)\/manifest$/,
      handler: (c, _req, _url, _bound, params) => {
        const pageId = params[0]!;
        if (!PAGE_ID.test(pageId)) return json({ ok: false, code: "INVALID_PAGE_ID", message: "page_id is invalid." }, 400);
        const man = readManifest(c, pageId);
        if (man === "missing") return json({ ok: false, code: "MANIFEST_NOT_FOUND", message: `No manifest for ${pageId}.` }, 404);
        if (man === "corrupt") return json({ ok: false, code: "MANIFEST_CORRUPT", message: "Manifest is corrupt." }, 500);
        return json(man);
      },
    },
    {
      method: "GET",
      pattern: /^\/api\/playground\/preview\/([^/]+)\/rounds\/([^/]+)$/,
      handler: (c, _req, _url, _bound, params) => {
        const pageId = params[0]!;
        const n = params[1]!;
        if (!PAGE_ID.test(pageId) || !ROUND.test(n)) return json({ ok: false, code: "INVALID_PAGE_ID", message: "Path parameter is invalid." }, 400);
        const man = readManifest(c, pageId);
        if (man === "corrupt") return json({ ok: false, code: "MANIFEST_CORRUPT", message: "Manifest is corrupt." }, 500);
        if (man === "missing" || !man.rounds.some((r) => r.round === Number(n))) {
          return json({ ok: false, code: "ROUND_NOT_FOUND", message: `Round ${n} is not listed.` }, 404);
        }
        const path = join(c.preview_dir, pageId, `round_${n}.json`);
        if (!existsSync(path)) return json({ ok: false, code: "ROUND_NOT_FOUND", message: `Round ${n} is missing.` }, 404);
        try {
          return json(JSON.parse(readFileSync(path, "utf8")));
        } catch {
          return json({ ok: false, code: "ROUND_CORRUPT", message: "Round snapshot is corrupt." }, 500);
        }
      },
    },
    {
      method: "GET",
      pattern: /^\/api\/playground\/preview\/([^/]+)\/events$/,
      handler: (c, req, _url, _bound, params) => {
        const pageId = params[0]!;
        if (!PAGE_ID.test(pageId)) return json({ ok: false, code: "INVALID_PAGE_ID", message: "page_id is invalid." }, 400);
        let current: ReadableStreamDefaultController<Uint8Array> | null = null;
        const stream = new ReadableStream<Uint8Array>({
          start(controller) {
            current = controller;
            controller.enqueue(encoder.encode(": connected\n\n"));
            subscribe(pageId, controller);
            req.signal.addEventListener("abort", () => {
              if (current) drop(pageId, current);
            });
          },
          cancel() {
            if (current) drop(pageId, current);
          },
        });
        return new Response(stream, {
          status: 200,
          headers: { ...NOSNIFF, "content-type": "text/event-stream", "cache-control": "no-cache", "x-accel-buffering": "no" },
        });
      },
    },
  ];

  function handle(req: Request): Response | Promise<Response> {
    const url = new URL(req.url);
    if (!hostOk(req, bound)) return plain("Forbidden host.", 403);
    const path = url.pathname;
    const matched = routes.filter((r) => r.pattern.test(path));
    if (matched.length === 0) return plain("Not found.", 404);
    const route = matched.find((r) => r.method === req.method);
    if (!route) return plain("Method not allowed.", 405);
    if (route.mutate) {
      if (!originOk(req, bound)) return plain("Forbidden origin.", 403);
      if (req.headers.get("sec-fetch-site") === "cross-site") return plain("Forbidden fetch site.", 403);
      if (mediaType(req) !== "application/json") return plain("Unsupported media type.", 415);
    }
    const params = route.pattern.exec(path)?.slice(1) ?? [];
    return route.handler(ctx, req, url, bound, params);
  }

  let server: ReturnType<typeof Bun.serve>;
  try {
    server = Bun.serve({
      hostname: HOST,
      port: ctx.preview_port,
      reusePort: false,
      development: false,
      maxRequestBodySize: BODY_CAP,
      fetch: (req, srv) => {
        if (new URL(req.url).pathname.endsWith("/events")) srv.timeout(req, 0);
        return handle(req);
      },
      error: (err) => {
        console.error(`[preview] ${err.message}`);
        return plain("Internal error.", 500);
      },
    });
  } catch (err) {
    const message = `Cannot bind preview server on ${HOST}:${ctx.preview_port}: ${(err as Error).message}`;
    console.error(`[preview] ${message}`);
    throw new PreviewPortError(message);
  }
  bound = server.port ?? ctx.preview_port;
  const origin = `http://${HOST}:${bound}`;
  console.error(`[preview] listening on ${origin}/preview/<page_id>`);

  return {
    port: bound,
    origin,
    stop: () => {
      for (const [pageId, watch] of watches) {
        clearInterval(watch.timer);
        for (const sub of watch.subscribers) {
          try {
            sub.close();
          } catch {
            // already closed
          }
        }
        watches.delete(pageId);
      }
      void server.stop(true);
    },
  };
}
