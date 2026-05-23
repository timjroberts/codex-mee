---
last_updated: 2026-05-23
---
# MADE Generation Pipeline

## Summary
The current MADE generation branch is organized as `generate` -> `synthesize` -> `implement` -> `review`. The key operational artifact is `plan.md`, which acts as a detailed execution contract for implementation. (source: conversations/2026-05-21-made-profile-composition.md)

### Sources
- conversations/2026-05-21-made-profile-composition.md
- conversations/2026-05-22-made-specifying-deterministic-tests.md

---

## Planning Artifacts

Synthesis now writes `plan.md` and `outline.md` into `.made/plan`, using a hierarchy that mirrors `.made/spec`. This keeps synthesized artifacts separate from source specifications while preserving navigability by unit. (source: conversations/2026-05-21-made-profile-composition.md)

`plan.md` is intended to be implementation-grade. It should contain phased work, target file paths, file-by-file change instructions, ownership information, and testing or verification steps. The design assumption is that `implement` may be performed by a less capable model that follows the plan mechanically. (source: conversations/2026-05-21-made-profile-composition.md)

`outline.md` is the corresponding high-level structural summary of the planned change. (source: conversations/2026-05-21-made-profile-composition.md)

See [MADE Planning Artifacts](./made-planning-artifacts.md) for the current contract of these artifacts and their traceability requirements.

## Synthesis Behavior

Synthesis is allowed to ask clarifying questions and suggest changes to specifications, shapes, or profiles when the inputs are underspecified or inconsistent. The preferred behavior is to surface these problems explicitly rather than silently compensating for them in the plan. (source: conversations/2026-05-21-made-profile-composition.md)

Synthesis should be framed as regeneration from `spec.md`, `shape.json`, and active profiles. Existing generated code may be inspected for repository conventions or useful implementation ideas, but it is not a source of requirements and must not become an implicit contract. (source: conversations/2026-05-22-made-specifying-deterministic-tests.md)

When behavioral requirements are described in prose without a direct `shape.json` anchor, synthesis and review are expected to preserve stronger traceability so those requirements do not disappear into interpretation. (source: conversations/2026-05-22-made-specifying-deterministic-tests.md)

## Implementation Behavior

Implementation is expected to follow `plan.md` phase by phase, while still treating the specification as authoritative if the plan and spec conflict. (source: conversations/2026-05-21-made-profile-composition.md)

Implementation should preserve the behavior and constraints described by the spec and active profiles, but does not need to preserve incidental implementation structure from prior generated output. If prior output suggests a reusable pattern worth keeping, that should be promoted into spec or profile guidance rather than carried implicitly. (source: conversations/2026-05-22-made-specifying-deterministic-tests.md)

The current proving-ground CLI convention also shows that profile-driven implementation can require regeneration after
profile refinement. In the `aimee` example, the `hi` container was re-synthesized and regenerated after the
`nodejs_typescript/cli_app` profile was tightened to require a separate `src/bin.ts` entrypoint and a `bin` mapping
to packed output. (source: conversations/2026-05-21-made-profile-composition.md)

## CLI Packaging Convention

The current `nodejs_typescript/cli_app` convention separates:

- library implementation in `src/index.ts`
- command-line entrypoint in `src/bin.ts`
- `package.json#bin` targeting the packed binary output

In the current `aimee` example, packed outputs appear under `dist/dist/...`, and that is intentional because
`publishConfig.directory` points publishing at the outer `dist` folder. This means a manifest path such as
`./dist/esm/bin.js` resolves correctly from the published package root. (source: conversations/2026-05-21-made-profile-composition.md)

## Related Pages

- [MADE](./made.md)
- [MADE Activity Skills](./made-activity-skills.md)
- [MADE Activities Reference](./made-activities-reference.md)
- [MADE Profile Composition](./made-profile-composition.md)
- [MADE Planning Artifacts](./made-planning-artifacts.md)
- [MADE Aimee Proving Ground](./made-aimee-proving-ground.md)
- [MADE Specification Contracts](./made-specification-contracts.md)
