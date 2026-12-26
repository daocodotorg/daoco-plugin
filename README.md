# Daoco plugin

Marketing for personal and business brands, connected to [Daoco](https://daoco.org).

Daoco uses your brand’s voice, sources, and past results to research, draft,
and schedule marketing work. You can prioritize website improvements for
your growth goal, review event plans, save references in notebooks, and
see where AI answers mention or recommend your brand.

Sign in to create an account or use an existing one. Start a brand from a
website, public profiles, a description, or project files. The app uses one
assistant slot per workspace where it makes changes. Its first brand read
can also claim a slot when the app has none. Marketing work runs in
Daoco and uses workspace credits. Direct reads are free.

## Installation

Grok Build: open `/plugin`, search for **Daoco**, and install.

Claude Code: run `/plugin install daoco --marketplace daocodotorg/daoco-plugin`.

Cursor: install **Daoco** from the Cursor Marketplace.

ChatGPT and Codex: install the **Daoco** plugin from the plugin directory. It connects to
`https://backend.daoco.org/mcp`; the listing lives in `.codex-plugin/plugin.json`.
`scripts/build-chatgpt-zip.sh` checks the package and writes the upload to
`dist/daoco-chatgpt-<version>.zip`.

Any MCP client: add `https://backend.daoco.org/mcp` as a remote MCP server. Setup
for each client is in the [Daoco docs](https://docs.daoco.org/connections/ai-apps).

On first connection, the client opens Daoco sign-in in the browser. Sign in with
your Daoco account, or with a verified email to create one. Do not paste a
password, access token, or verification code into chat.

## What it includes

- MCP server `daoco` at `https://backend.daoco.org/mcp` (streamable HTTP).
  Tools marked with an asterisk are unavailable in ChatGPT. Describe
  workflows in plain language there.
  - Brands: `list_brands`, `use_brand`, `create_brand`, `review_brand_setup`,
    `get_brand_context`, `get_brand_status`, `get_brief`, `get_brand_visuals`,
    `list_brand_documents`, `get_brand_document`, `create_brand_document`,
    `update_brand_document`, `request_document_level`, `search_brand`,
    `export_brand`, `pull_brand`*, `push_brand`*.
  - Notebooks: `list_notebooks`, `read_notebook`, `create_notebook`,
    `add_notebook_entries`, `update_notebook_entry`, `remove_notebook_entry`,
    `archive_notebook`, `move_document_to_notebook`.
  - Starter kits: `list_kits`, `get_kit`, `install_kit`*, `uninstall_kit`*.
  - Saved content and events: `list_email_drafts`, `get_email_draft`,
    `save_email_draft`, `preview_email`, `save_page_draft`, `preview_page`,
    `list_company_posts`, `list_share_pages`, `list_events`, `get_event`.
  - Skills: `list_skills`, `create_skill`, `get_skill`*, `import_skill`*.
  - Work: `list_work`, `upload_file`, `start_work`, `run_workflow`*,
    `list_workflows`*, `continue_work`, `get_work_status`, `read_work`,
    `stop_work`, `get_output`, `list_updates`.
  - Posting and results: `list_channels`, `get_connect_link`, `create_post`,
    `create_posts`, `preview_post`, `update_post`, `schedule_post`, `get_post`,
    `cancel_post`, `delete_post`, `get_results`.
  - Assets: `save_assets`, `inspect_asset`, `compare_creatives`.
  - Connected apps: `list_connections`, `find_assets`, `find_store_records`,
    `find_pages`, `get_site_report`, `list_apps`*, `call_app_tool`*,
    `get_app_call`*, `cancel_app_call`*.
  - Website and ideas: `get_visibility_report`, `set_owned_sites`,
    `set_website_preferences`,
    `list_improvements`, `get_improvement`,
    `update_improvement`, `list_content_ideas`, `add_content_ideas`,
    `record_learning`.
  - Memory, agents, and automations: `remember`, `forget`, `post_note`,
    `read_notes`, `set_app_name`, `list_automations`, `create_automation`,
    `update_automation`, `delete_automation`.
- `daoco-notebooks` collects sources, examples, and observations separately
  from brand guidance.
- `daoco-starter-kits` explains roles and setup, previews changes where
  supported, and links to the Kits page in ChatGPT.
- `daoco-marketing`: the shared workflow. What each client offers, brand
  selection, where the brand stands, starting and following work, files,
  results, and approvals.
- `daoco-brand-setup`: create a brand, walk through its setup review, connect
  accounts, and offer the first work Daoco suggests.
- `daoco-brand-context`: the brand, the brief for one piece of work, reading
  and changing the brand's documents through their edit levels, the person's
  saved rules (`remember`, `forget`), and export.
- `daoco-content-and-creative`: brief content and media work, then revise it in
  the same thread.
- `daoco-research-and-planning`: research, plans, post results, what to make
  next, and adding ideas and learnings.
- `daoco-social-posting`: save a post exactly as written, publish or schedule
  it under the brand's approval settings, and read how it did.
- `daoco-connected-apps`: read the brand's store, files, designs, and Search
  Console, call a connected app's tool, or ask a question across apps.
- `daoco-website-improvements`: work through Daoco's site fixes in your
  codebase and record progress back in Daoco.
- `daoco-automations`: set up, change, pause, and delete recurring and
  event-driven work, without repeating work another automation already does.
- `daoco-agent-team`: several agents in one brand, such as a researcher, a
  writer, an editor per account, and a lead: one identity per agent, handoffs
  on the Agent board, idea claims, and learning from results.
- `daoco-skills`: the brand's skills and workflows: list them, make one from
  finished work or instructions, and move `SKILL.md` folders into or out of
  Daoco under the brand's skill intake level.

These skills use the same Daoco runtime for both personal and business brands.
They adapt to the selected brand's context and the person's goal. Full
production procedures stay in Daoco so they can improve without a plugin update.

## Grok Bot templates

`grok-bots/` holds eight ready-made Grok Bots built on this plugin, one file per
bot with its name, title, description, routines, and instructions: Brand Desk,
Week of Posts, What's Working, Reply Desk, Website Fix Desk, Competitor Watch,
Repurpose Desk, and Brand Crew Lead. They work alone or as a crew on one brand.
[grok-bots/README.md](https://github.com/daocodotorg/daoco-plugin/tree/main/grok-bots) says how to make each one in Grok and
submit it to grok-bot.directory.

## Example requests

- "What type of site does Daoco detect, and which goal is active?"
- "Prioritize qualified leads for my website and leave the site type alone."
- "Show me the highest-priority fixes from my last audit."
- "Find the sources we saved about customer onboarding and quote the originals."
- "Which starter kits fit our team, and what would they run each week?"
- "Show me the promotion timeline for our next event."
- "Which questions led AI assistants to recommend competitors instead of us?"
- "Set up my personal brand in Daoco from my LinkedIn profile."
- "Use my personal brand in Daoco to draft a LinkedIn post from these notes."
- "Create three product launch images for my business in Daoco in the style of this reference image."
- "Ask Daoco to research which topics matter to my audience."
- "Show me the finished images from that Daoco thread."
- "What is waiting for my review in Daoco?"
- "Schedule this post to my LinkedIn and X for Tuesday at 9am."
- "Pull this week's new deals from HubSpot through Daoco."
- "Every Monday at 8am, have Daoco review last week's posts."
- "How did my posts this week do against my usual?"
- "Set up a researcher, a writer, and an editor for my X account."
- "Work on my queued Daoco website improvements."
- "What should I post next, based on what has worked?"

The plugin never approves anything. Publishing, scheduling, and changes in
connected apps follow the brand's approval settings in Daoco, and a person
decides any approval there or from their personal assistant. `start_work`,
`run_workflow`, `continue_work`, `create_skill`, and automation runs use the workspace's Daoco
credits; reads, posting, notes, and connected-app calls do not.

## Authentication

OAuth 2.1 with WorkOS AuthKit as the authorization server. The access token's
audience is the MCP endpoint, and it is sent as `Authorization: Bearer` on
`/mcp`. No API key is stored in the plugin. Tools are scoped to the brands in
the signed-in person's Daoco workspaces.

Network endpoints:

- `https://backend.daoco.org/mcp`: hosted MCP server
- `https://backend.daoco.org/.well-known/oauth-protected-resource/mcp`:
  protected resource metadata
- `https://auth.daoco.org`: sign-in and token issuance

Documentation: https://docs.daoco.org/connections/ai-apps

## Release checks

With the Daoco source checkout and its dependencies available, run
`bun scripts/check-tool-catalog.mjs /path/to/daoco` against the release
branch. It checks the tool inventory, ChatGPT exclusions and skill coverage.
Then run `scripts/build-chatgpt-zip.sh` to validate the manifests and package
the ChatGPT upload. The archive stays local in `dist/`.

## License

Proprietary. Use of the hosted service is governed by Daoco's
[terms](https://daoco.org/tos) and [privacy policy](https://daoco.org/privacy).
