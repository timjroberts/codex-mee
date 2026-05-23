---
last_updated: 2026-05-23
---
# MADE Specification Contracts

## Summary
MADE currently separates structural contracts from behavioral contracts by keeping `shape.json` focused on declarations and type/interface structure, while writing deterministic behavioral expectations in `spec.md` prose. The intent is to preserve externally meaningful contracts without forcing synthesis to preserve incidental implementation structure. (source: conversations/2026-05-22-made-specifying-deterministic-tests.md)

### Sources
- conversations/2026-05-22-made-specifying-deterministic-tests.md

---

## Contract Boundary

`shape.json` should preserve structural and type-level contracts, including declarations such as imports, types, functions, parameters, return types, and thrown error types. It should not become the place where runtime example scenarios or broader behavioral narratives are encoded. (source: conversations/2026-05-22-made-specifying-deterministic-tests.md)

Behavioral preservation belongs in `spec.md`, where deterministic expectations should be written as explicit prose invariants, example scenarios, and determinism assumptions. This is considered sufficient for deterministic test generation when the prose is precise enough that tests are not inferred by guesswork. (source: conversations/2026-05-22-made-specifying-deterministic-tests.md)

When prose statements describe obligations for a declaration represented in `shape.json`, the prose should explicitly name that subject, for example by using headings such as `## \`greet\``. (source: conversations/2026-05-22-made-specifying-deterministic-tests.md)

## Behavioral Traceability

Broader unit-level behavior that is not anchored to a declaration in `shape.json` is still allowed in prose, but it is more open to interpretation during synthesis. Because of that, downstream planning, implementation, and review should trace those requirements explicitly. (source: conversations/2026-05-22-made-specifying-deterministic-tests.md)

The current direction is therefore not "everything must be represented structurally", but rather "everything that must be preserved should be stated explicitly somewhere auditable". For structural contracts that place is `shape.json`; for behavioral contracts that place is usually `spec.md`. (source: conversations/2026-05-22-made-specifying-deterministic-tests.md)

## Profiles And Implementation Style

Profiles may constrain implementation style, runtime choices, and package conventions without changing the preserved behavior of a spec. In the current discussion, adopting Effect and `@effect/cli` for a CLI container was treated as a profile concern rather than a specification change. (source: conversations/2026-05-22-made-specifying-deterministic-tests.md)

This means preserving the specification contract does not require preserving a specific internal architecture unless the spec or an active profile explicitly says so. (source: conversations/2026-05-22-made-specifying-deterministic-tests.md)

## Regeneration Semantics

Synthesis should be framed as regeneration from `spec.md`, `shape.json`, and active profiles. Existing generated code may be inspected for repository conventions or useful patterns, but it is not upstream intent and must not silently become a preserved contract. (source: conversations/2026-05-22-made-specifying-deterministic-tests.md)

If generated output reveals a reusable pattern worth keeping, that pattern should be reported back as a candidate improvement to a spec or profile rather than being preserved implicitly in future synthesis plans. (source: conversations/2026-05-22-made-specifying-deterministic-tests.md)

## Open Questions

It remains unverified whether prose-only behavioral structure will stay deterministic enough for more complex examples, or whether a separate structured behavioral artifact will eventually be needed. (source: conversations/2026-05-22-made-specifying-deterministic-tests.md)

## Related Pages

- [MADE](./made.md)
- [MADE Activity Skills](./made-activity-skills.md)
- [MADE Generation Pipeline](./made-generation-pipeline.md)
- [MADE Profile Composition](./made-profile-composition.md)
- [MADE Aimee Proving Ground](./made-aimee-proving-ground.md)
