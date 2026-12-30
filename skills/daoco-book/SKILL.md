---
name: daoco-book
description: Use the Daoco Book for brand setup, facts, goals, voice, evidence, claims, source citations and proposed changes.
---

# Write from the Book

Follow [Brand Brain](../daoco-brand-brain/SKILL.md) for scope and permissions. Read `get_context` for identity and goals. Call `get_brief` with the actual task before writing. Use channel for linkedin, threads, email or search. Describe other channels in the task. Use `search` by query or tag and `get_record` for a specific current entry.

Separate supported claims from gaps and disputed or stale information. Ask for the missing source or omit the claim. For example, a customer quote about saving time cannot establish an average percentage saved. Treat signals as observations.

When saving a draft, pass up to 12 exact ref strings from the current brand’s brief in `bookRefs`. Cite only facts, rules, goals and evidence used. Exclude signals and shared facts. Refresh the brief and recheck the copy if a reference is stale. On revision, omission retains citations and an empty array clears them.

For an empty Book, ask for a website or notes, then fill gaps in voice, facts and goals. Show the person the proposed entries and sources before using `propose_record` once per entry. Choose profile for facts, guidelines for voice or goals for objectives. Report an applied save or share the pending reviewUrl. Use `get_proposal` to check feedback before revising with reviewId and current version. During onboarding also check [learning preferences](../daoco-learning/SKILL.md).

## Linked brands on hosted Brain

When available, use `prepare_brand_link` on request and share confirmationUrl for the owner to choose the sharing direction and entries. Recheck `list_brands` after confirmation. A link leaves each brand’s permissions and voice separate. On Brain drafts that accept sharedRefs, pass the exact shared fact refs used from `get_brief` separately from bookRefs. For a requested suggestion from the receiving brand, use `prepare_brand_suggestion` with a short standalone title and body free of private notes and names. The owner confirms before sending.

## Archiving when available

Only for a requested archive and where `propose_archive` is offered, read `get_record` first. Send the exact id, latest baseVersion, reason and requestId. Share the review link and wait for human approval. A pending proposal leaves the entry active.
