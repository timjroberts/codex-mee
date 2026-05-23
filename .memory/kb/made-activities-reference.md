---
last_updated: 2026-05-23
---
# MADE Activities Reference

## Summary
MADE currently organizes work into six named activities: `specify`, `schedule`, `generate`, `synthesize`, `implement`, and `review`. Each activity has a distinct contract so that specification refinement, dependency ordering, planning, code generation, and conformance checking do not collapse into one vague workflow. (source: conversations/2026-05-21-made-profile-composition.md)

### Sources
- conversations/2026-05-21-made-profile-composition.md
- conversations/2026-05-22-made-specifying-deterministic-tests.md

---

## Activity List

The current MADE activity pipeline recognized in project memory is:

1. `specify`
2. `schedule`
3. `generate`
4. `synthesize`
5. `implement`
6. `review` (source: conversations/2026-05-21-made-profile-composition.md)

`generate` is treated as the parent activity for `synthesize`, `implement`, and `review`, while `specify` and `schedule` remain separate top-level concerns. (source: conversations/2026-05-21-made-profile-composition.md)

## Activity Contracts

### `specify`

`specify` refines source intent and contract boundaries. Current guidance keeps `shape.json` focused on declarations and type/interface structure while writing behavioral preservation in `spec.md` prose, including invariants, example scenarios, and determinism assumptions when needed. (source: conversations/2026-05-21-made-profile-composition.md) (source: conversations/2026-05-22-made-specifying-deterministic-tests.md)

### `schedule`

`schedule` reasons about dependency scope and ordering across the work to be done. Its role is to make downstream generation more explicit about sequencing and scope rather than leaving those concerns implicit. (source: conversations/2026-05-21-made-profile-composition.md)

### `generate`

`generate` coordinates the downstream generation branch. In the current model it acts as the parent activity that frames the work later carried by `synthesize`, `implement`, and `review`. (source: conversations/2026-05-21-made-profile-composition.md)

### `synthesize`

`synthesize` produces planning artifacts and may surface underspecification or inconsistencies in specs, shapes, or profiles. It should treat regeneration as flowing from `spec.md`, `shape.json`, and active profiles rather than from incidental generated output. (source: conversations/2026-05-21-made-profile-composition.md) (source: conversations/2026-05-22-made-specifying-deterministic-tests.md)

### `implement`

`implement` follows synthesized artifacts to make code changes. It should preserve the contracts described by the spec and active profiles while remaining free to synthesize implementation structure unless those structures are explicitly constrained. (source: conversations/2026-05-21-made-profile-composition.md) (source: conversations/2026-05-22-made-specifying-deterministic-tests.md)

### `review`

`review` checks conformance and drift. In the current guidance, this includes tracing behavioral requirements that may live in prose rather than in `shape.json`, especially when those requirements are less structurally anchored. (source: conversations/2026-05-21-made-profile-composition.md) (source: conversations/2026-05-22-made-specifying-deterministic-tests.md)

## Current Design Intent

The activity split exists to avoid collapsing the MADE workflow into one generic skill with an unclear contract. The current memory treats these activities as separate operational concerns, even when they may be invoked together in one user-facing request. (source: conversations/2026-05-21-made-profile-composition.md)

## Related Pages

- [MADE](./made.md)
- [MADE Activity Skills](./made-activity-skills.md)
- [MADE Generation Pipeline](./made-generation-pipeline.md)
- [MADE Planning Artifacts](./made-planning-artifacts.md)
- [MADE Specification Contracts](./made-specification-contracts.md)
