---
last_updated: 2026-05-21
---
# MADE Generation Pipeline

## Summary
The current MADE generation branch is organized as `generate` -> `synthesize` -> `implement` -> `review`. The key operational artifact is `plan.md`, which acts as a detailed execution contract for implementation. (source: conversations/2026-05-21-made-profile-composition.md)

### Sources
- conversations/2026-05-21-made-profile-composition.md

---

## Planning Artifacts

Synthesis now writes `plan.md` and `outline.md` into `.made/plan`, using a hierarchy that mirrors `.made/spec`. This keeps synthesized artifacts separate from source specifications while preserving navigability by unit. (source: conversations/2026-05-21-made-profile-composition.md)

`plan.md` is intended to be implementation-grade. It should contain phased work, target file paths, file-by-file change instructions, ownership information, and testing or verification steps. The design assumption is that `implement` may be performed by a less capable model that follows the plan mechanically. (source: conversations/2026-05-21-made-profile-composition.md)

`outline.md` is the corresponding high-level structural summary of the planned change. (source: conversations/2026-05-21-made-profile-composition.md)

## Synthesis Behavior

Synthesis is allowed to ask clarifying questions and suggest changes to specifications, shapes, or profiles when the inputs are underspecified or inconsistent. The preferred behavior is to surface these problems explicitly rather than silently compensating for them in the plan. (source: conversations/2026-05-21-made-profile-composition.md)

## Implementation Behavior

Implementation is expected to follow `plan.md` phase by phase, while still treating the specification as authoritative if the plan and spec conflict. (source: conversations/2026-05-21-made-profile-composition.md)

## Related Pages

- [MADE](./made.md)
- [MADE Activity Skills](./made-activity-skills.md)
- [MADE Profile Composition](./made-profile-composition.md)
- [MADE Aimee Proving Ground](./made-aimee-proving-ground.md)
