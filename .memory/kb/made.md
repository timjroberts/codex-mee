---
last_updated: 2026-05-21
---
# MADE

## Summary
Model-Agentic Driven Engineering (MADE) is a specification-first approach where platform-neutral specifications and platform-specific profiles drive code generation. The current understanding in this repo emphasizes clear activity boundaries, profile composition semantics, and code as a generated artifact subordinate to specification intent. (source: conversations/2026-05-21-made-profile-composition.md)

### Sources
- conversations/2026-05-21-made-profile-composition.md
- made.md

---

## Core Idea

MADE combines platform-neutral specifications with platform-specific profiles to generate software systems. In this model, code is treated as commodity to the specification, and fixes should ideally be captured in the specification or related MADE artifacts before regeneration. (source: made.md)

The current working interpretation is that MADE is viable as a lightweight repository-local workflow, not only as an abstract methodology. The `aimee` example and the new local plugin in `codex-mee` were used to validate that interpretation. (source: conversations/2026-05-21-made-profile-composition.md)

## Activity Pipeline

The activity pipeline currently recognized in project memory is:

- `specify`
- `schedule`
- `generate`
- `synthesize`
- `implement`
- `review`

`generate` is treated as the parent activity for `synthesize`, `implement`, and `review`, while `specify` and `schedule` remain separate top-level concerns. (source: conversations/2026-05-21-made-profile-composition.md)

## Source Of Truth

Specifications are the source of truth. Plans, generated code, and reviews should stay aligned with specification intent, constraints, invariants, and test expectations. `shape.json` is treated as an architectural contract rather than a loose hint. (source: conversations/2026-05-21-made-profile-composition.md)

## Related Pages

- [MADE Activity Skills](./made-activity-skills.md)
- [MADE Profile Composition](./made-profile-composition.md)
- [MADE Generation Pipeline](./made-generation-pipeline.md)
- [MADE Aimee Proving Ground](./made-aimee-proving-ground.md)
