---
last_updated: 2026-05-21
---
# MADE Activity Skills

## Summary
The local `made` plugin in `codex-mee` is now organized around MADE activities rather than one undifferentiated skill. This gives each stage of the workflow a clearer contract, inputs, and outputs. (source: conversations/2026-05-21-made-profile-composition.md)

### Sources
- conversations/2026-05-21-made-profile-composition.md

---

## Current Skill Structure

The current `made` plugin includes a top-level `made` router plus dedicated activity skills: `specify`, `schedule`, `generate`, `synthesize`, `implement`, and `review`. (source: conversations/2026-05-21-made-profile-composition.md)

This structure was chosen because MADE activities have materially different contracts:

- `specify` refines source intent and boundaries.
- `schedule` reasons about dependency scope and ordering.
- `generate` coordinates the downstream generation branch.
- `synthesize` produces planning artifacts.
- `implement` follows those artifacts to make code changes.
- `review` checks conformance and drift. (source: conversations/2026-05-21-made-profile-composition.md)

## Design Intent

The activity split exists to avoid collapsing the MADE pipeline into one vague workflow. The expectation is that a user request should be routed to the most appropriate activity rather than forcing a single skill to improvise across all stages. (source: conversations/2026-05-21-made-profile-composition.md)

## Related Pages

- [MADE](./made.md)
- [MADE Generation Pipeline](./made-generation-pipeline.md)
