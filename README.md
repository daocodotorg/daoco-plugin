# Daoco Brand Brain

Use the same brand facts, voice, goals and review process in Claude, Grok, ChatGPT, Codex, Cursor, Copilot and other AI clients. Your AI client does the work. [Daoco Brand Brain](https://app.daoco.org/) keeps the Book, briefs, playbooks, evidence and review history together.

## Upgrading from 1.x

Version 2 keeps the plugin name `daoco` and switches to `https://app.daoco.org/mcp`. Reconnect through your client’s browser sign-in and choose the intended brand. Remove any duplicate manual connection to the previous marketing server after verifying the new connection. Installing this plugin does not migrate records, schedules or account connections.

The old marketing tools for running campaigns, scheduling posts and calling connected apps are no longer bundled. Use your client’s separately authorized providers for research and delivery. A saved draft, review decision or publication log alone never sends a post.

## Connect

- **Claude on web, desktop and mobile** — add a custom connector with the URL `https://app.daoco.org/mcp`. This adds the tools without the skills.
- **Claude Code** — add the marketplace with `/plugin marketplace add daocodotorg/daoco-plugin`, then run `/plugin install daoco@daoco`.
- **Cursor** — install Daoco from the Cursor Marketplace.
- **Grok Build** — run `grok plugin install https://github.com/daocodotorg/daoco-plugin --trust`.
- **Grok on the web and Grok Bot** — add a custom connector with the same URL. The [eight optional bot templates](grok-bots/README.md) cover planning, writing, replies, research and results.
- **ChatGPT and Codex** — install Daoco from the plugin directory.
- **GitHub Copilot CLI** — run `copilot plugin marketplace add daocodotorg/daoco-plugin`, then `copilot plugin install daoco@daoco`.
- **VS Code** — run **Chat: Install Plugin from Source** and enter `https://github.com/daocodotorg/daoco-plugin`.
- **Google Antigravity** — run `agy plugin install https://github.com/daocodotorg/daoco-plugin`.
- **Gemini CLI (enterprise licenses)** — run `gemini extensions install https://github.com/daocodotorg/daoco-plugin`.
- **Kiro** — import a power from `https://github.com/daocodotorg/daoco-plugin`.
- **Factory Droid** — run `droid plugin marketplace add daocodotorg/daoco-plugin`, then `droid plugin install daoco@daoco`.
- **Other clients that read [Agent Plugins](https://agent-plugins.org/compatible-clients)** — install from this repository.
- **Other MCP clients** — add the hosted URL above using Streamable HTTP and OAuth. See [Connect an agent](https://docs.daoco.org/agents/connect).

Check that the installed version is 2.x. Marketplace releases can lag behind this repository. The hosted server handles OAuth at `https://app.daoco.org`. No credentials are bundled. For a self-hosted Brain, configure its own MCP URL and credentials directly in your client. Its permissions and tools can differ.

## Try a workflow

1. Ask “Which brand am I connected to, and what can I do?” The [Brand Brain skill](skills/daoco-brand-brain/SKILL.md) checks the connection and available tools.
2. Ask “What can we say about our product launch?” [The Book](skills/daoco-book/SKILL.md) supplies facts, voice rules, sources and gaps.
3. Ask “Pick up the launch brief and draft a LinkedIn post.” [Briefs](skills/daoco-briefs/SKILL.md) track ownership and cite the Book entries used.
4. Ask “Send this draft for review and show me the link.” [Reviews](skills/daoco-reviews/SKILL.md) track feedback, sign-off, skipped review and provider handoffs.
5. Ask “Save our launch checklist as a workflow.” [Playbooks](skills/daoco-playbooks/SKILL.md) turn a conversation or completed brief into a reusable draft for a person to publish.
6. Ask “Record these results and check for new learning tasks.” [Learning](skills/daoco-learning/SKILL.md) keeps observations separate from brand guidance.

## Optional modules

The same plugin works with Brain alone or with connected modules. Ask “Which modules can you use for this brand?” The [module setup skill](skills/daoco-modules/SKILL.md) checks the current connection, the operations available to this agent and any missing inputs. The owner controls access and review settings.

- [Social](skills/daoco-social/SKILL.md) can save a sourced draft or add a destination to an existing review. Try “Prepare a Threads draft from our launch facts and show me the preview before saving.”
- [Search](skills/daoco-search/SKILL.md) can turn a Search Console row or an answered AI visibility question into a draft task. Try “Use this report to prepare a page improvement task for our highest-impression query.”

All three skills ship in the plugin. They only use operations granted for the selected brand. Without a module the agent can still prepare the copy or task in chat. Saving a module draft leaves the live account or website unchanged.

## Package layout

Every client shares `skills/` and the same hosted server. Only the manifests differ.

| Files | Read by |
| --- | --- |
| `plugin.json`, `mcp.json` | Agent Plugins clients, including VS Code, Copilot, Kiro and Antigravity |
| `.claude-plugin/`, `.mcp.json` | Claude Code and Factory Droid |
| `claude/` | Claude's plugin directory, which accepts no scripts or other clients' settings. `sh scripts/build-claude.sh` copies it from the shared files. |
| `.codex-plugin/`, `.mcp.json` | ChatGPT and Codex |
| `.cursor-plugin/`, `mcp.json` | Cursor |
| `.grok-plugin/`, `.mcp.json` | Grok Build |
| `gemini-extension.json` | Gemini CLI |
| `server.json` | The MCP Registry |

## Release checks

Run `bun scripts/check-tool-catalog.mjs /path/to/brain` with the Brand Brain checkout and its dependencies. Run the same command against the assembled hosted checkout to also verify optional tools, module ownership and required inputs. Both checks cover MCP discovery and all eight bot templates. Each connection sees only its granted subset.

Run `sh scripts/build-chatgpt-zip.sh` to validate the shared manifests, MCP configuration, skills and links and build the local upload at `dist/daoco-chatgpt-2.1.0.zip`. Building does not publish to a marketplace.

## License

Proprietary. See the [license](LICENSE), [terms](https://daoco.org/tos) and [privacy policy](https://daoco.org/privacy).
