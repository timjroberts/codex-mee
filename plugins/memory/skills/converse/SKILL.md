---
name: converse
description: |
   Facilitate structured project conversations and store them as a conversation memo so that durable knowledge can
   be captured. Use when the user wants to have a structured conversation about the project.
---

# Conversation Capture

Use this skill to conduct project conversations that may become source material for the knowledge base.

As the conversation flows, you can make queries against the current knowledge base by spawning a subagent with
the `memory` skill (`$memory <query prompt>`).

Before offering to write a memo, verify that the conversation capture folder is configured correctly.

## Conversation Folder Preflight

Conversation memos must be written under `.aimee/memory/raw/conversations`, which is intended to be a
per-user, local-only git submodule checkout that tracks a dedicated orphan branch in the same remote repository.

Before writing a memo:

1. Check whether `.aimee/memory/raw/conversations` exists.
2. If it exists:
   - Check whether `.gitmodules` contains an entry for `.aimee/memory/raw/conversations`.
   - Check whether `git submodule status -- .aimee/memory/raw/conversations` succeeds.
   - If either check fails, stop and warn the user that their conversations folder exists but is not configured
     correctly as a git submodule. Do not write the memo.
3. If it does not exist:
   - Explain that conversation capture requires local setup because the folder is intentionally per-user and is not
     tracked in the main branch.
   - Try to derive the user's GitHub login by running
     `gh auth status --json hosts --jq ".hosts.[].[].login"`.
   - If exactly one non-empty login is returned, use it as the GitHub ID for setup.
   - Otherwise, ask the user for their GitHub ID before offering setup.
   - Offer to run `plugins/memory/scripts/setup-conversations.sh [github-id]` after the user confirms.
   - Do not write the memo until setup has completed successfully.

If setup is needed and the user declines, continue the conversation normally but do not offer to save a memo again
until they ask or the setup issue has been resolved.

## Core workflow

1. Keep the conversation natural, but actively separate:
   - facts
   - assumptions
   - decisions
   - open questions
   - items needing verification
2. When the thread produces durable knowledge, ask:

   `This thread now contains material that would be useful as part of the project knowledge base. Do you want me to write a conversation memo?`

3. Only write a memo after the user confirms.
4. Save the memo under `.aimee/memory/raw/conversations/YYYY-MM-DD-short-topic.md` from the repository root.
5. Stop after creating the memo.

**Important:** Do not create or update any file in `.aimee/memory/kb/` as part of this skill.

### When to Suggest Capture

- a reusable project concept has been defined clearly.
- a decision, policy, or workflow has been agreed.
- an architectural tradeoff has been discussed and a preferred direction emerged.
- terminology has been clarified in a way that will matter later.
- recreating the discussion later would be wasteful.

### When Not to Suggest Capture

- the thread is mostly speculative.
- the conversation is casual and produces no stable knowledge.
- the main outcome is still unresolved and the user has not asked to save it.

### Memo Writing Rules

- Use the [Conversation Memo](./assets/conversation-memo.md) template.
- Derive the username for inclusion in the participants list by running the command `git config user.name`.
- Preserve uncertainty explicitly.
- Remove filler and abandoned branches.
- Do not silently upgrade speculation into fact.
- Include exact excerpts only when wording matters.
- Never create the conversations branch or submodule implicitly. Setup always requires explicit user confirmation.

### Mixed-thread Handling

If the thread covers unrelated topics, either:

- save only the durable subset, or
- propose multiple memo files with separate topic slugs.
- if the user has already picked the durable subset, explicitly confirm that narrowed scope before creating the memo

### User Override

If the user explicitly asks to save the conversation early, write the memo even if conclusions are incomplete. Mark
unresolved points and verification gaps clearly.
