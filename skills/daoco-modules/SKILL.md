---
name: daoco-modules
description: Check which Daoco modules this brand has, prepare an optional module handoff, or explain access, trial and team review setup.
---

# Check the connection before preparing a handoff

Resolve the brand with [Brand Brain](../daoco-brand-brain/SKILL.md). For onboarding, summarize only the connected modules and useful actions the agent can actually take. Skip module setup for ordinary Brain work.

1. Use `list_modules` for this brand and `list_capabilities` where available. Check the installation, mode and granted operations. A missing row means this connection lacks visible access. It says nothing about what the owner purchased.
2. Check the exact operation and required inputs in the native schema or `search_tools` filtered by brand and module. Require both the grant and an available operation. Follow discovery pagination if needed. Label demo destinations and simulated data. Never infer live provider access.
3. Read `get_brief` for the task. For a new proposal verify an eligible current local Book source with `get_record`. Use its sourceId and numeric sourceVersion. Keep source, review and installation versions distinct.
4. Prepare a preview with brand, destination or finding, source, and expected effect. A request to prepare stops here. For a requested write use the matching installationId and settingsVersion from discovery (the installation’s version in list_modules), plus a fresh requestId. Reuse it only for an identical retry. On changed access, source or settings, refresh and recheck before submitting a changed request.
5. Read the receipt, report the actual state and share any reviewUrl. Avoid creating a second Brain draft for the same submission.

Use [Social](../daoco-social/SKILL.md) for draft destinations and [Search](../daoco-search/SKILL.md) for selected evidence. For other installed modules, follow only their discovered operations and schemas. Never copy Social or Search fields into an unrelated module.

If discovery is unavailable, access is missing or a required input is absent, prepare the copy or task in chat and identify the missing step. Offer a Brain brief if useful. Never route around denied permissions.

## Owner setup

Where offered, read `get_billing_setup` for an access or trial question. Pass a product only when requested. Show returned dates, estimates and owner links. Connection, billing and cancellation decisions belong to the owner. Recheck access after they finish.

For team review routing use `get_review_stages` for Social or Search. On an explicit change request use `prepare_review_stages` with ordered stages as JSON text, eligible reviewer IDs and each stage’s any/all rule. An empty array removes all stages. Show the change and confirmationUrl, then re-read after the owner saves. Keep personal preferences separate.
