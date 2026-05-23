---
last_updated: 2026-05-23
---
# MADE Planning Artifacts

## Summary
The current MADE generation flow treats `.made/plan` as the home for synthesized planning artifacts, with `plan.md` as the implementation-grade execution contract and `outline.md` as the corresponding higher-level structural summary. These artifacts are subordinate to the specification and should preserve traceability back to spec and profile requirements. (source: conversations/2026-05-21-made-profile-composition.md) (source: conversations/2026-05-22-made-specifying-deterministic-tests.md)

### Sources
- conversations/2026-05-21-made-profile-composition.md
- conversations/2026-05-22-made-specifying-deterministic-tests.md

---

## Artifact Layout

Synthesis writes `plan.md` and `outline.md` into `.made/plan`, using a hierarchy that mirrors `.made/spec`. This keeps generated planning artifacts separate from source specifications while preserving navigability by unit. (source: conversations/2026-05-21-made-profile-composition.md)

## `plan.md`

`plan.md` is intended to be implementation-grade. It should contain phased work, target file paths, file-by-file change instructions, ownership information, and testing or verification steps. The current design assumes `implement` may be performed by a less capable model that follows the plan mechanically. (source: conversations/2026-05-21-made-profile-composition.md)

The plan must still remain subordinate to the specification. If plan and spec conflict, implementation should treat the specification as authoritative. (source: conversations/2026-05-21-made-profile-composition.md)

## `outline.md`

`outline.md` is the higher-level structural summary of the planned change. It complements `plan.md` by preserving the main shape of the intended implementation without replacing the detailed execution contract. (source: conversations/2026-05-21-made-profile-composition.md)

## Traceability Expectations

When behavioral requirements are expressed in prose without a direct `shape.json` anchor, synthesized planning artifacts should preserve stronger traceability so those requirements do not disappear into interpretation during implementation or review. (source: conversations/2026-05-22-made-specifying-deterministic-tests.md)

Current regeneration guidance also means planning artifacts should not silently preserve incidental behavior copied from earlier generated code. Reusable patterns observed in generated output should instead be promoted back into specs or profiles if they are meant to persist. (source: conversations/2026-05-22-made-specifying-deterministic-tests.md)

## Related Pages

- [MADE](./made.md)
- [MADE Activities Reference](./made-activities-reference.md)
- [MADE Generation Pipeline](./made-generation-pipeline.md)
- [MADE Specification Contracts](./made-specification-contracts.md)
