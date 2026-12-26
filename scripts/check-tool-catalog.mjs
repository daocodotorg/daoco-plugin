// Run with Bun so the sibling Daoco checkout can load its TypeScript sources.
import assert from "node:assert/strict";
import { readFileSync, readdirSync } from "node:fs";
import { resolve } from "node:path";

const root = process.argv[2];
if (!root) throw new Error("Usage: bun scripts/check-tool-catalog.mjs /path/to/daoco");
const { listMcpToolsForClient, CHATGPT_MCP_TOOL_SURFACE } = await import(
  resolve(root, "packages/convex/convex/mcpServer/toolCatalog.ts")
);
const read = file => readFileSync(new URL("../" + file, import.meta.url), "utf8");
const inventory = read("README.md").split("  - Brands:")[1].split("\n- `daoco-")[0];
const documented = [...inventory.matchAll(/`([a-z_]+)`(\*)?/g)];
const names = tools => tools.map(tool => tool.name).sort();
const full = names(listMcpToolsForClient());
const chat = names(listMcpToolsForClient(CHATGPT_MCP_TOOL_SURFACE));
assert.deepEqual(documented.map(m => m[1]).sort(), full, "Check the README tool list");
assert.deepEqual(documented.filter(m => !m[2]).map(m => m[1]).sort(), chat, "Check the README ChatGPT exclusions");

const skills = readdirSync(new URL("../skills/", import.meta.url))
  .filter(name => name.startsWith("daoco-"))
  .map(name => read(`skills/${name}/SKILL.md`)).join("\n");
for (const tool of full) {
  assert.ok(skills.includes("`" + tool + "`"), `Missing skill guidance for ${tool}`);
}
console.log(`Verified ${full.length} tools, including ${chat.length} offered to ChatGPT.`);
