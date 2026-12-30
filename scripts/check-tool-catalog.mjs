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
const catalog = new Set([...Object.keys(hostedTools), "search_tools", "call_tool"]);
const mentions = text => [...text.matchAll(/`([a-z][a-z_0-9]*)`/g)]
  .map(m => m[1])
  .filter(name => name.includes("_") || catalog.has(name));
const documented = new Set(mentions(skills));
assert.deepEqual([...documented].sort(), [...catalog].sort(), "Check skill coverage against hosted tools and discovery");
const bots = readdirSync(new URL("../grok-bots/", import.meta.url)).filter(file => /^\d+.*\.md$/.test(file));
assert.equal(bots.length, 8);
for (const file of bots) {
  const text = read("grok-bots/" + file);
  assert.ok(text.includes("https://app.daoco.org/mcp"), file);
  for (const name of mentions(text)) assert.ok(catalog.has(name), file + ": unknown tool " + name);
}
console.log("Verified " + catalog.size + " operations across skills and checked " + bots.length + " Grok bots.");
