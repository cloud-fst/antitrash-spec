import { expect, test } from "bun:test";
import { mkdtempSync, writeFileSync } from "node:fs";
import { tmpdir } from "node:os";
import { join } from "node:path";
import { exampleGatewayConfig, GatewayConfigError, loadGatewayConfig, parseGatewayConfig } from "../../../impl/p_llm_gateway/gateway_route_load/gateway_route_load";

test("loads a config file named by the environment", () => {
  const path = join(mkdtempSync(join(tmpdir(), "cfg-")), "models.json");
  writeFileSync(path, JSON.stringify(exampleGatewayConfig()));
  expect(loadGatewayConfig({ MODELS_CONFIG_PATH: path })).toEqual(exampleGatewayConfig());
});

test("fails loud on missing config, unmapped provider, and unmapped role", () => {
  expect(() => loadGatewayConfig({})).toThrow(GatewayConfigError);
  expect(() => loadGatewayConfig({ MODELS_CONFIG_PATH: "/nonexistent/models.json" })).toThrow("Cannot read");
  const a: any = structuredClone(exampleGatewayConfig());
  a.routes.critic.provider = "acme";
  expect(() => parseGatewayConfig(a)).toThrow("routes.critic.provider");
  const b: any = structuredClone(exampleGatewayConfig());
  b.routes.poet = b.routes.critic;
  expect(() => parseGatewayConfig(b)).toThrow(GatewayConfigError);
});
