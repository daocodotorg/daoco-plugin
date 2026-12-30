// Run with Bun to load the hosted Brand Brain TypeScript catalog.
import assert from "node:assert/strict";
import { readFileSync, readdirSync } from "node:fs";
import { resolve } from "node:path";

const root = process.argv[2];
if (!root) throw new Error("Usage: bun scripts/check-tool-catalog.mjs /path/to/brain");
const { hostedTools } = await import(resolve(root, "src/cloud/agentTools.ts"));
const read = file => readFileSync(new URL("../" + file, import.meta.url), "utf8");
const skills = readdirSync(new URL("../skills/", import.meta.url))
  .filter(name => name.startsWith("daoco-"))
  .map(name => read("skills/" + name + "/SKILL.md")).join("\n");
const { buildMcpCatalog } = await import(resolve(root, "src/server/mcpCatalog.ts"));
const catalog = new Set(Object.keys(hostedTools));
const modules = new Map(Object.values(hostedTools).filter(t => t.module).map(t => [t.module, null]));
const listed = buildMcpCatalog(hostedTools).list(modules, undefined, true);
assert.equal(listed.nextCursor, undefined, "List all granted tools upfront");
assert.deepEqual(new Set(listed.tools.map(t => t.name)), catalog);
for (const tool of listed.tools) {
  assert.ok(!["search_tools", "call_tool"].includes(tool.name));
  assert.ok(tool.description?.trim() && tool.inputSchema?.type === "object", tool.name);
  for (const key of ["readOnlyHint", "destructiveHint", "openWorldHint"]) {
    assert.equal(typeof tool.annotations?.[key], "boolean", tool.name + "." + key);
  }
}
// Standalone Brain intentionally has no installed modules. Keep hosted-only
// guidance testable there, and check it against real grants in a hosted build.
const optional = {
  "daoco-book": ["prepare_brand_link", "prepare_brand_suggestion"],
  "daoco-modules": ["get_billing_setup", "get_review_stages", "prepare_review_stages"],
  "daoco-social": ["submit_social_draft", "add_social_platform"],
  "daoco-search": ["create_search_task", "create_visibility_task"],
};
const hosted = "get_billing_setup" in hostedTools;
for (const [skill, names] of Object.entries(optional)) {
  const text = read("skills/" + skill + "/SKILL.md");
  for (const name of names) {
    assert.ok(text.includes("`" + name + "`"), skill + " missing " + name);
    if (!hosted) catalog.add(name);
    else if (["daoco-social", "daoco-search"].includes(skill)) {
      assert.equal(hostedTools[name]?.module, skill.slice(6), name + " module mismatch");
      for (const field of hostedTools[name].required) {
        assert.ok(text.includes(field), skill + " missing required field " + field);
      }
    }
  }
}
const mentions = text => [...text.matchAll(/`([a-z][a-z_0-9]*)`/g)]
  .map(m => m[1])
  .filter(name => name.includes("_") || catalog.has(name));
const documented = new Set(mentions(skills));
// Some Brain versions offer archive proposals independently of module support.
if (!catalog.has("propose_archive")) documented.delete("propose_archive");
assert.deepEqual([...documented].sort(), [...catalog].sort(), "Check skill coverage against hosted tools and discovery");
const bots = readdirSync(new URL("../grok-bots/", import.meta.url)).filter(file => /^\d+.*\.md$/.test(file));
assert.equal(bots.length, 8);
for (const file of bots) {
  const text = read("grok-bots/" + file);
  assert.ok(text.includes("https://app.daoco.org/mcp"), file);
  for (const name of mentions(text)) assert.ok(catalog.has(name), file + ": unknown tool " + name);
}
console.log("Verified " + listed.tools.length + " " +
  (hosted ? "hosted" : "standalone") + " operations and checked " + bots.length + " Grok bots.");
