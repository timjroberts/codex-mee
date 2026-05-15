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
- Derive the userid for inclusion by running the command `gh auth status --json hosts --jq ".hosts.[].[].login"`. If
	it fails, then set it equal to the username.
- Preserve uncertainty explicitly.
- Remove filler and abandoned branches.
- Do not silently upgrade speculation into fact.
- Include exact excerpts only when wording matters.

### Mixed-thread Handling

If the thread covers unrelated topics, either:

- save only the durable subset, or
- propose multiple memo files with separate topic slugs.
- if the user has already picked the durable subset, explicitly confirm that narrowed scope before creating the memo

### User Override

If the user explicitly asks to save the conversation early, write the memo even if conclusions are incomplete. Mark
unresolved points and verification gaps clearly.
