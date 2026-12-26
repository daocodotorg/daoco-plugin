---
name: daoco-skills
description: See the skills and workflows a personal or business brand can use in Daoco, turn finished Daoco work or the person's instructions into a new skill, bring a skill the person already has into Daoco, or take one of Daoco's skills into this app. Use when the person asks what Daoco knows how to do for the brand, wants to save a way of working for next time, or wants to move a SKILL.md into or out of Daoco.
---

# Brand skills

Read [the shared Daoco workflow](../daoco-marketing/SKILL.md) for brand selection and tool boundaries. A skill is a way of working Daoco's specialists follow; a workflow is a skill with fixed steps and a command.

## See what the brand has

`list_skills` lists the workspace's skills that reach this brand, drafts included, and Daoco's built-in skills switched on for it: each with its name, `whenToUse`, `source`, `status` (draft or published), whether it is a workflow and its steps, and a `reviewUrl` for a workspace skill. It also returns `intakeLevel` and `publishesAtOnce`, which say what happens to a new skill from this app, and the Skills page link. Answer from it in plain words; a draft is not in use yet.

## Make a skill in Daoco

`create_skill` starts work in Daoco's Skills specialist, which writes the skill. It uses workspace credits and runs like `start_work`: keep the `threadId` and follow it with `get_work_status` and `read_work`.

- With `threadId`, the skill is made from the last finished work in that thread, such as a run the person liked and wants repeated. It is refused when the thread has no finished work.
- Without `threadId`, it writes a new skill from the person's `instructions` alone. That skill is always saved as a draft.

Put the person's own description of how the work should go in `instructions`. Do not add steps, claims, or rules they did not give.

## Move a skill in or out

Where they are listed (not on ChatGPT):

- `import_skill` hands Daoco skills in the Agent Skills format, as skill folders in `files` or one `SKILL.md` in `document`. Send only skills the person asked to bring in.
- `get_skill` returns one Daoco skill as Agent Skills files, with the folder name to save it under. A workflow comes back as a launcher that runs it in Daoco with `run_workflow`, because its steps run on Daoco's specialists; ask for `variant: "source"` only when the person wants the steps themselves. Save the files only where the person asked.

## What decides a new skill

The brand's skill intake level, set in Daoco by someone with **Manage skills in every brand**, decides each new skill. At **live**, a new skill is published at once only when this app's person has that permission; otherwise it is saved as a draft. At **ask**, it is saved as a draft for that person to publish on the Skills page. At **locked**, nothing is saved. A change to a skill the brand already has always waits for a person, and a skill a person archived stays archived.

Report each skill's `status` as it came back (`published`, `draft`, `refused`, or `unchanged`) with its `reviewUrl`, and say who can publish a draft. The app never publishes a draft itself. These tools are refused while skill exchange is switched off for the app.
