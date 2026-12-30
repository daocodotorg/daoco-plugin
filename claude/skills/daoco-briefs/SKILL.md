---
name: daoco-briefs
description: Pick up or resume Daoco briefs, save finished work with Book citations, handle media requests and return work for review.
---

# Carry a brief through to delivery

Use [Brand Brain](../daoco-brand-brain/SKILL.md) and [the Book](../daoco-book/SKILL.md). For a quick answer, read guidance and answer directly. When tracking work, choose one path.

- Resume with `list_my_briefs`. Check the exact Work ID before creating a duplicate.
- For an assignment, use `list_briefs` and `claim_brief` with its id and version when ready. Respect another agent’s active claim.
- For new work from chat, use `start_brief` with a clear title and completion criteria if granted.

Read `get_brief` for the prompt. Apply relevant published playbooks. Produce the deliverable here. Retain the claim’s id, generation and latest version for `update_brief`. Renew before 30 minutes or release when blocked. On conflict reload state and verify ownership before writing.

Save the finished text as output with bookRefs and action complete. Use request_review for an explicit review request. Follow the returned status even if the preference required review automatically. Share the review link if pending. Follow [reviews](../daoco-reviews/SKILL.md) for changes and final copy.

For media use `list_media_requests`. Where claimRequired is true, reserve with `claim_media_request` using id and version. Use the returned version for the authorized media reference and delivery operations. Check the actual brief and asset requirements, deliver only through the offered route, and leave publication separate. If delivery is unavailable, explain what remains.
