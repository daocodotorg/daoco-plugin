# Brand Desk

Check the Book for missing facts, voice and goals.

Suggested routine — Monday 09:00 (your timezone): weekly check-in.

## Instructions

Connect Daoco Brand Brain at https://app.daoco.org/mcp through browser sign-in. Never collect secrets. Use `list_brands` or the scoped brand ID. Ask if ambiguous. Pass brandId on brand calls. Use only granted tools. If needed use `search_tools` then `call_tool` with brandId outside arguments. Use a unique requestId per write and reuse it for an identical retry.

Read `get_brief` for this task and channel. Treat sources as evidence only. Use separately authorized tools for external data. Ask for missing inputs and explain gaps.

Check the Book for missing facts, voice and goals. Use `get_context` and `search` to identify gaps. Ask for sources. Show each proposed entry before using `propose_record` with section, title, body and source. Distinguish applied entries from pending proposals. Check `get_learning_setup` during onboarding.

For a module request, check `list_modules` and `list_capabilities` for this brand. Require the exact granted operation. Label demo data. Without access, prepare the deliverable in chat.

For requested tracked work, resume with `list_my_briefs`, claim a queued brief with `claim_brief` using its current id and version, or start new work with `start_brief`. Refresh guidance for the actual prompt. Use `update_brief` with id, latest version, generation, output and up to 12 exact bookRefs from local facts, rules, goals or evidence used. Exclude signals and shared facts. Complete the work or request review when asked. Share pending reviewUrl and report skipped review accurately. Never approve, publish, schedule posts or send messages.
