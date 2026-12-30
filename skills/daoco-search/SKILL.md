---
name: daoco-search
description: Optional Daoco Search module. Prepare a draft task from one Search Console row or one answered AI visibility question when granted.
---

# Turn evidence into one Search task

Follow [module discovery](../daoco-modules/SKILL.md) first. Identify the brand, target page or question, evidence date, proposed improvement and how to measure it. Use supplied evidence or a separately authorized read. Without access or a suitable report, return that plan in chat and specify the missing input.

For a requested task include current sourceId, sourceVersion, installationId, settingsVersion and requestId. Send report as JSON text containing only the selected evidence. Keep the original values and omit unrelated rows, personal data and credentials.

- For `create_search_task` include siteUrl, startDate, endDate, dimensions for query and page, and exactly one rows entry with keys containing query and page, clicks, impressions and position. Match the outer query, page and endDate exactly. Use a clean page URL without credentials, query string or fragment. If cleaning changes the evidence, obtain a matching row first.
- For `create_visibility_task` include exactly one entry in snapshots with status ok, engine, promptText, mentioned and cited from an answered check. Match outer engine and promptText exactly. Preserve relevant verified citations. Never turn an unanswered check into a negative result.

Report the draft task and review status. Creating a task makes no website edit, indexing request, crawl or paid visibility check.
