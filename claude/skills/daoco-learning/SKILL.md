---
name: daoco-learning
description: Set up Daoco learning, record sourced research and performance, and handle assigned learning tasks.
---

# Learn from evidence

Follow [Brand Brain](../daoco-brand-brain/SKILL.md). During onboarding read `get_learning_setup`. If unconfigured, explain Observe, Suggest and Adapt using the returned options. Pass mode only for a requested change. Share confirmationUrl and check again after owner confirmation. Schedule only the returned authorized recurring task with an available scheduler. Check for duplicates and report whether it was scheduled.

For assigned work, use `list_learning_tasks` then `claim_learning_task` with id and version when ready. Read `get_brief` and compare the evidence with existing guidance. Within the 30-minute claim use `update_learning_task` with claimId and action propose for one reusable guideline, skip with a reason for weak or duplicate evidence, or release if blocked. Keep the assigned scope and sources.

Use `record_signal` for a concise sourced observation with title, body, source, externalId and observedAt. Exclude raw reports, identities and credentials. Observations cannot establish brand policy.

For measured results, verify the publication and source first. Use `record_result` with reviewId and approved reviewVersion from `get_review`, or `record_work_result` with workId and workVersion for completed work without review. Supply channel, publicationId, publishedAt, metric, count, source and inclusive UTC windowStart and windowEnd. Never invent missing measurements. Share evidence with peers only on explicit request.
