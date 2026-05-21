---
last_updated: 2026-05-21
---
# MADE Profile Composition

## Summary
MADE profile composition is currently modeled as a dependency graph with explicit semantics for `includes`, `requires`, and `runsAfter`. This separation is intended to keep profile activation, validation, and execution order deterministic. (source: conversations/2026-05-21-made-profile-composition.md)

### Sources
- conversations/2026-05-21-made-profile-composition.md

---

## Core Semantics

`includes` is composition from the parent profile's point of view, while `requires` is dependency from the child profile's point of view. `runsAfter` is only an ordering constraint and must not activate profiles. (source: conversations/2026-05-21-made-profile-composition.md)

`requires` should imply execution precedence even if `runsAfter` is omitted. This means dependency edges are expected to influence both graph validity and effective order. (source: conversations/2026-05-21-made-profile-composition.md)

## Resolution Model

The current intended resolver behavior is:

1. Start from explicitly selected profiles.
2. Expand `includes` transitively.
3. Expand `requires` transitively.
4. Validate applicability, missing dependencies, and cycles.
5. Apply `runsAfter` only within the already active set.

Inactive `runsAfter` references should not activate additional profiles. They may be ignored or warned on, but not treated as graph expansion. (source: conversations/2026-05-21-made-profile-composition.md)

## Current Design Direction

The design direction separates Node.js concerns from TypeScript concerns, with stack-level composite profiles such as `nodejs_typescript` used to express intended combinations. This avoids burying stack policy in lower-level app profiles. (source: conversations/2026-05-21-made-profile-composition.md)

## Open Areas

Open questions remain around the exact front-matter schema, artifact ownership declarations, and how regeneration should interact with handwritten code. (source: conversations/2026-05-21-made-profile-composition.md)

## Related Pages

- [MADE](./made.md)
- [MADE Generation Pipeline](./made-generation-pipeline.md)
