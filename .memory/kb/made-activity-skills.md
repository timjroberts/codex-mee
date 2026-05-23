---
last_updated: 2026-05-23
---
# MADE Activity Skills

## Summary
The local `made` plugin in `codex-mee` is now organized around MADE activities rather than one undifferentiated skill. This gives each stage of the workflow a clearer contract, inputs, and outputs, and now includes more explicit guidance on how specifications should express deterministic behavioral requirements. (source: conversations/2026-05-21-made-profile-composition.md) (source: conversations/2026-05-22-made-specifying-deterministic-tests.md)

### Sources
- conversations/2026-05-21-made-profile-composition.md
- conversations/2026-05-22-made-specifying-deterministic-tests.md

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

## Current Specification Guidance

The `specify` activity is now expected to keep `shape.json` focused on type and interface structure while writing behavioral preservation in `spec.md` prose. Current preferred prose sections include invariants, example scenarios, and determinism assumptions, with subject-oriented headings when behavior applies to declarations represented in `shape.json`. (source: conversations/2026-05-22-made-specifying-deterministic-tests.md)

The activity guidance also now distinguishes between preserving contracts and preserving implementations: agents should preserve the contracts described by specs and active profiles, but are otherwise free to synthesize implementation structure and mechanisms unless those are explicitly constrained. (source: conversations/2026-05-22-made-specifying-deterministic-tests.md)

## Related Pages

- [MADE](./made.md)
- [MADE Activities Reference](./made-activities-reference.md)
- [MADE Generation Pipeline](./made-generation-pipeline.md)
- [MADE Specification Contracts](./made-specification-contracts.md)
