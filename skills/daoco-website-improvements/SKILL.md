---
name: daoco-website-improvements
description: Work through the website fixes Daoco's site audits and AI visibility checks found, such as titles, meta descriptions, structured data, FAQ sections, or missing pages, and record progress back in Daoco. Use for site audits, AI visibility reports, competitor citations, website goals, site type, owned sites, or when the person asks to fix their site's SEO or AI visibility issues, or to work on improvements queued for an AI app.
---

# Fix the brand's website from Daoco's findings

Read [the shared Daoco workflow](../daoco-marketing/SKILL.md) for brand selection and tool boundaries.

Daoco audits the brand's site and checks how AI answer engines cite it, and records each fix on the Improve tab. This app sees the same list. A coding agent working in the site's own codebase can make the change, then tell Daoco. These tools change only Daoco's record; nothing on the website changes through them.

## Read the site type and growth goal

Start with `get_brand_status` for questions about site settings. In `websitePreferences`, `category` is the saved choice and `effectiveCategory` is the type in use. For example, if they are `auto` and `publication`, say Daoco currently detects a publication. If detection is `unknown` or the read is unavailable, avoid guessing. A site type alone does not tell you which goal the person wants.

For a one-time comparison, leave preferences unchanged. For an explicit ongoing change, use `set_website_preferences` where available. It saves immediately and requires Edit brand identity. Send only the requested fields and report the returned preferences.

- `category` accepts `personal`, `publication`, `store`, `product`, `services`, `organization`, `documentation`, or `mixed`. Reset it with `auto` to follow the profile again.
- `goal` accepts `traffic` for organic visits, `clicks` for search clicks, `subscribers` for signups, `leads` for qualified inquiries, `sales` for purchases, or `authority` for recognition and citations. To clear the target while keeping the site type, send only `goal: "auto"` with the brand ID.

If the tool is unavailable, link to Website preferences when Daoco provides a link. Keep setup optional and use the setup field names in [brand setup](../daoco-brand-setup/SKILL.md).

## Choose an audit or review existing findings

For prioritization, read existing improvements first. Use the returned priority, the site type and the saved goal to explain the order. For search clicks, look for high impressions and low click-through rates. For subscriber growth, check signup paths and completed signups where measured. Avoid claiming conversions from search clicks alone.

For a requested new full-site audit, use the listed `site-audit` workflow where available. In ChatGPT, describe the audit in plain language through `start_work`. Mention the credit cost. Distinguish URLs discovered, pages examined in depth, and the ranked preview. A short list of priorities does not establish how many URLs were audited. Report only counts the run provides.

## Read visibility and site ownership

Use `get_visibility_report` for the last completed check. Give its date and comparison period. A null report means no completed check. Respect a new baseline when engines changed. Distinguish mentions, citations and recommendations. Give the judged coverage with a partial recommendation rate. An empty `lostQuestions` list is inconclusive unless `lostQuestionsComplete` is true. Trace a gap’s `candidateId` to `get_improvement` as `id`. Starting a fresh check is separate paid work.

Read `ownedSites` from `get_brand_status`. Only on request, use `set_owned_sites` with ordered add or remove changes. Explain the scope first. An ordinary domain includes subdomains, while a shared platform profile covers that account. This affects where fixes may be written and which citations count as the brand’s. Report each refusal and the resulting list. Prior checks keep their original scope.

## Pick the work

Work on improvements only when the person asks. "Work on my queued improvements" means `list_improvements` with `status: "queued"`: the ones set aside in Daoco with Queue for AI app. `get_brand_context` says how many are queued. Otherwise list by `status` or `route` and let the person choose; results page with `cursor`.

Each improvement has a plain-words `why`, its target page, priority, `status`, and `progress`. `in_flight` means a Daoco thread is on it, and `started` means an app or an unpublished page is; leave both alone unless the person says otherwise. `open` with `stillFoundAt` means a fix marked done that a later check still found; it can be taken on again. `route` says how the brand wants that kind of fix made: `ai_app` (this app), `cms`, or `github` (Daoco makes it), or `none` (a fix on another site).

Call `get_improvement` before changing anything. It gives the measured signal, the suggested change, what the audit saw on the page, the target query, and when it counts as done. When the brand's Search Console is connected, `get_site_report` shows how the page or query is doing now, with no workspace credits.

## Make the change

1. Record `update_improvement` with `status: "in_progress"` before starting, with a `note` (the branch or what is changing). Pass `ids` for up to 20 at once. If the reply says someone else already has it, stop and tell the person.
2. Make the change in the codebase the person is working in, following its conventions. Base copy on the suggested change and the brand's saved context (`get_brief` with a `task`). Do not invent facts, prices, authors, reviews, or data to satisfy a finding; ask the person or leave it.
3. Record `status: "done"` with a `note` and a `link` (commit, pull request, or live page) once the change is live, not when it is only committed or in review. If it is merged but not deployed, keep it `in_progress` and say so.
4. Hand an improvement back with `status: "todo"` when the app will not finish it.

Daoco confirms fixes itself. Anything a page audit measures (title, meta description, headings, alt text, structured data, canonical, robots, Open Graph, FAQ, comparison table, named author) waits as `waiting_live` until the next audit of that page measures it fixed. Other fixes count as live unless the check that found them records them again. Then Daoco measures the result. Report the status the reply gives, not "fixed".

## When Daoco should make the change

For a fix routed to `cms` or `github`, or when the person would rather Daoco did it, ask Daoco to make it: the `fix-site` workflow with the improvement's id through `run_workflow` where it is listed, or `start_work` asking in words to fix that improvement. It uses workspace credits, and its changes to a live site ask for approval in Daoco. A suggested new page is made from its idea's `startWork` (see `list_content_ideas` in `daoco-research-and-planning`).
