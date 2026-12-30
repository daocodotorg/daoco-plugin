#!/bin/sh
# Builds dist/daoco-chatgpt-<version>.zip, the package uploaded to ChatGPT's
# plugin directory. ChatGPT reads the listing from .codex-plugin/plugin.json,
# the MCP server from .mcp.json, and the skills from skills/.
set -eu
cd "$(dirname "$0")/.."

manifest=.codex-plugin/plugin.json
version=$(node -e 'console.log(require("./'"$manifest"'").version)')

# Checks ChatGPT's upload or our own conventions have tripped on before.
node - "$manifest" <<'JS'
const fs = require("fs");
const path = require("path");
const manifest = JSON.parse(fs.readFileSync(process.argv[2], "utf8"));
const fail = (message) => { console.error(`build-chatgpt-zip: ${message}`); process.exit(1); };
if (manifest.interface?.screenshots) fail("remove interface.screenshots: the ChatGPT upload rejects it");
const subtitle = manifest.interface?.shortDescription;
if (typeof subtitle !== "string" || !subtitle.trim() || subtitle.length > 30) {
  fail("interface.shortDescription must be 1 to 30 characters");
}
for (const key of ["logo", "composerIcon"]) {
  const file = manifest.interface?.[key];
  if (!file || !fs.existsSync(file)) fail(`interface.${key} (${file}) is missing`);
}
const read = file => JSON.parse(fs.readFileSync(file, "utf8"));
for (const file of [".claude-plugin/plugin.json", ".cursor-plugin/plugin.json", ".grok-plugin/plugin.json", ".claude-plugin/marketplace.json", "plugin.json", "gemini-extension.json"]) {
  const data = read(file);
  const plugin = data.plugins ? data.plugins.find(p => p.name === manifest.name) : data;
  for (const key of ["name", "version", "description"]) {
    if (plugin?.[key] !== manifest[key]) fail(`${file} disagrees with ${process.argv[2]} on ${key}`);
  }
}
for (const [plugin, config] of [[manifest, "./.mcp.json"], [read(".cursor-plugin/plugin.json"), "./mcp.json"]]) {
  if (plugin.skills !== "./skills/" || plugin.mcpServers !== config) fail(`check skills and MCP paths for ${config}`);
  if (read(config).mcpServers?.daoco?.url !== "https://app.daoco.org/mcp") fail(`unexpected endpoint in ${config}`);
}
// The portable package and the clients that read it reject unknown fields, so
// keep these files to exactly what each published schema allows.
const endpoint = "https://app.daoco.org/mcp";
const schema = name => `https://agent-plugins.org/schemas/1.0.0/${name}.schema.json`;
const portable = read("mcp.json");
if (read("plugin.json").$schema !== schema("plugin") || portable.$schema !== schema("mcp")) {
  fail("plugin.json and mcp.json must declare the same Agent Plugins version");
}
if (JSON.stringify(portable.mcpServers.daoco) !== JSON.stringify({ type: "streamable-http", url: endpoint })) {
  fail("mcp.json must hold only the streamable-http type and endpoint");
}
if (read("gemini-extension.json").mcpServers?.daoco?.httpUrl !== endpoint) fail("unexpected endpoint in gemini-extension.json");
const registry = read("server.json");
if (registry.version !== manifest.version) fail("server.json disagrees on version");
if (registry.description.length > 100) fail("server.json description is over 100 characters");
if (registry.remotes?.length !== 1 || registry.remotes[0].type !== "streamable-http" || registry.remotes[0].url !== endpoint) {
  fail("unexpected remote in server.json");
}
const servers = read(manifest.mcpServers).mcpServers;
const server = servers.daoco;
const cases = manifest.extensions?.["com.openai"]?.review?.test_cases;
if (Object.keys(servers).length !== 1 || server.extensions?.["com.openai"]?.review?.test_cases) {
  fail("plugin-level review cases require one server without its own cases");
}
for (const [kind, count] of [["positive", 5], ["negative", 3]]) {
  const rows = cases?.[kind];
  if (!Array.isArray(rows) || rows.length !== count) fail("expected " + count + " " + kind + " cases");
  const fields = ["description", "prompt"];
  if (kind === "positive") fields.push("tools_triggered", "expected_behavior");
  rows.forEach((row, index) => {
    for (const field of fields) {
      if (typeof row?.[field] !== "string" || !row[field].trim()) fail(kind + " case " + (index + 1) + " missing " + field);
    }
    if (row.description.length > 4000) fail(kind + " case description exceeds 4000 characters");
  });
}
const auth = server.extensions?.["com.openai"]?.auth;
if (auth?.type !== "oauth" || auth.client?.mode !== "dcr" ||
    auth.resource !== server.url || !auth.baseScopes?.includes("brain")) {
  fail("declare Daoco OAuth with dynamic client registration and the brain scope");
}
for (const [key, route] of Object.entries({ authorizationUrl: "authorize", tokenUrl: "token", registrationUrl: "register" })) {
  if (auth[key] !== "https://app.daoco.org/api/mcp/" + route) fail("check OAuth " + key);
}
const router = fs.readFileSync("skills/daoco-brand-brain/SKILL.md", "utf8");
for (const dir of fs.readdirSync("skills")) {
  if (dir === ".DS_Store") continue;
  if (dir !== "daoco-brand-brain" && !router.includes("`" + dir + "`")) fail(`missing ${dir} in daoco-brand-brain`);
  const file = path.join("skills", dir, "SKILL.md");
  const text = fs.readFileSync(file, "utf8");
  const front = /^---\nname: (.+)\ndescription: (.+)\n---\n/.exec(text);
  if (!front) fail(`${file} needs name and description frontmatter`);
  if (front[1] !== dir) fail(`${file} is named ${front[1]}, its folder ${dir}`);
  if (front[2].length > 1024) fail(`${file} description is over 1024 characters`);
  for (const [, link] of text.matchAll(/\]\((\.\.\/[^)]+)\)/g)) {
    if (!fs.existsSync(path.join("skills", dir, link))) fail(`${file} links to missing ${link}`);
  }
}
JS

# Keep the Claude directory copy in step with the files just checked.
sh scripts/build-claude.sh

mkdir -p dist
out="dist/daoco-chatgpt-$version.zip"
tmp=$(mktemp -d dist/.chatgpt.XXXXXX)
trap 'rm -f "$tmp/upload.zip"; rmdir "$tmp"' EXIT
COPYFILE_DISABLE=1 zip -qX "$tmp/upload.zip" "$manifest" .mcp.json skills/*/SKILL.md assets/logo.svg assets/logo.png README.md LICENSE
unzip -tq "$tmp/upload.zip"
mv "$tmp/upload.zip" "$out"
echo "$out"
