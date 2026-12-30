#!/bin/sh
# Copies the shared plugin into claude/, the folder submitted to Claude's
# directory. The directory refuses scripts and other clients' settings, so the
# repository root cannot be submitted. Edit the originals, then run this.
# claude/README.md is the only file maintained there by hand.
set -eu
cd "$(dirname "$0")/.."

rm -rf claude/skills claude/.claude-plugin claude/assets
mkdir -p claude/.claude-plugin claude/assets claude/skills
cp .claude-plugin/plugin.json claude/.claude-plugin/plugin.json
cp assets/logo.png claude/assets/logo.png
cp LICENSE claude/LICENSE
for file in skills/*/SKILL.md; do
  mkdir -p "claude/$(dirname "$file")"
  cp "$file" "claude/$file"
done
node -e '
const fs = require("fs");
const { type, url } = JSON.parse(fs.readFileSync(".mcp.json", "utf8")).mcpServers.daoco;
fs.writeFileSync("claude/.mcp.json", JSON.stringify({ mcpServers: { daoco: { type, url } } }, null, 2) + "\n");
'

extra=$(find claude -type f ! -name '*.md' ! -name '*.json' ! -name logo.png ! -name LICENSE ! -name .DS_Store)
if [ -n "$extra" ]; then
  echo "build-claude: the Claude directory refuses these files: $extra" >&2
  exit 1
fi
