---
name: daoco-social
description: Optional Daoco Social module. Prepare a sourced post for a connected destination or add a platform to your own Social review when granted.
---

# Prepare a Social draft

Follow [module discovery](../daoco-modules/SKILL.md) first. For copy alone, draft in chat using [the Book](../daoco-book/SKILL.md). If Social is unavailable, return the caption, intended destination, source and any media notes without claiming a save.

- For a requested new draft, verify the exact platform ID and destination limits. Use `submit_social_draft` with platform, body, current Profile or References sourceId and sourceVersion, installationId, settingsVersion and requestId. Check the destination against the brand. Keep unsupported attachments as separate notes.
- To extend your own current submission, find it with `list_my_reviews` and check `get_review_handoff`. Use `add_social_platform` with review id, current version, new platform and installation fields plus requestId. The original source carries over. Reuse compatible copy and media or supply a destination-specific body. Resolve any required media omissions with the user before specifying one-based positions. This path always requires human review.

Report waiting, skipped or other returned status accurately. Neither operation schedules or publishes. For separately requested live delivery follow [review and delivery](../daoco-reviews/SKILL.md). Never treat a demo destination or a Social review ID as a live provider account or finished Brain Work ID.
