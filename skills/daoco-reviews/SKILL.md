---
name: daoco-reviews
description: Request or check Daoco reviews, revise copy, prepare preference changes and verify a publishing or scheduling handoff.
---

# Review and delivery

Follow [Brand Brain](../daoco-brand-brain/SKILL.md) and [Book citations](../daoco-book/SKILL.md). For an existing brief use [the brief workflow](../daoco-briefs/SKILL.md). Only use `submit_draft` for an explicit request to review new chat copy. Send title, body and bookRefs. Read the receipt. A completed draft with reviewSkipped has no human approval.

Use `list_my_reviews` and `get_review_handoff` for current feedback, required sign-offs and reviewUrl. Share that link with the person. For a proposal use `get_proposal` with reviewId. Revise only after changes are requested, using the same proposal tool with reviewId and current version. For a returned brief resume its current claim. Retrieve the final signed copy from the approved proposal or `get_review` with the brief’s review ID. Never cast a human vote or carry approval over to changed copy.

Read `get_review_settings` for the connecting person. Only on an explicit change request use `prepare_review_settings` for one change. Show before and after, share confirmationUrl, wait for the person to save and recheck the setting.

## Live delivery

Only act on an explicit publish or schedule request. Check destination, account, final text and timing. In YOLO mode call `get_publish_handoff` with the finished Work ID and exact version immediately before delivery. Require a permitted handoff and use its copy. Otherwise respect required sign-offs and use only the approved final copy. Stop on stale versions, pending review, unclear permission or demo accounts.

Use a separately authorized live provider. Check uncertain writes with the provider before retrying. For a confirmed YOLO delivery call `record_publication` with the same Work ID and version, destination, providerId, published or scheduled status and providerTime in UTC. If logging fails, retry only the log. Report scheduled and published distinctly.
