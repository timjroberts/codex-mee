---
participants:
  - timjroberts
  - ai
status: ingested
---
# MADE Specifying Deterministic Tests

**Date**: 2026-05-22  
**Participants**: Tim Roberts, AI agent

## Summary

The conversation refined how deterministic testing and preserved contracts should be represented in the MADE `specify` activity. The main conclusion was that `shape.json` should remain focused on preserved type and interface structure, while behavioral expectations should be written in prose in `spec.md`.

The discussion used the simple example in `~/github/aimee` and the `shape.schema.json` reference to ground the decision. The current example shows that generated tests are inferred from prose today, which is acceptable only when the prose is precise enough to produce deterministic expectations.

The preferred direction is to strengthen `spec.md` rather than overload `shape.json`. In practice, `specify` should encourage explicit sections for invariants, example scenarios, and determinism assumptions, while treating type-oriented structure as the responsibility of `shape.json`. Prose behavioral sections should refer explicitly to declarations from `shape.json` when applicable, and may be grouped by subject using headings such as `## \`greet\``.

The conversation later clarified two additional boundaries. First, broader unit-level behavior that is not anchored to a declaration in `shape.json` is allowed, but it is more open to interpretation during synthesis and therefore requires stronger traceability in synthesis and review. Second, MADE skills should make clear that agents must preserve the contracts described by specs and profiles, but are free to synthesize implementation structure and mechanisms unless those are explicitly constrained.

The thread also covered profile composition for CLI applications. The conclusion was that switching a CLI container to use Effect and `@effect/cli` should be expressible as a profile concern rather than a spec change: the specification preserves behavior, while profiles determine implementation style and required runtime/package conventions.

The discussion later extended into regeneration semantics. Existing generated code may be inspected during synthesis for repository conventions or useful implementation ideas, but it is not upstream intent and must not become an implicit contract. Synthesis should be framed as regeneration from `spec.md`, `shape.json`, and active profiles, with useful patterns from generated code reported back as proposed spec or profile improvements rather than silently preserved.

## Assumptions

- The current `shape.schema.json` in `aimee` is representative of the intended long-term role of `shape.json`.
- Generated tests will continue to be derived from specification artifacts rather than stored verbatim as source-owned test files in `.made/spec`.
- Profiles can impose implementation style and package conventions without requiring changes to behavior-preserving specs.

## Facts

- The current `made` and `specify` skills already describe tests and behavioral expectations as part of specification work.
- The `shape.schema.json` file in `aimee` defines `imports`, `types`, and `functions`, including parameter, return, and thrown error types.
- The example `hello-world/hi` generated test file in `aimee` currently contains concrete greeting expectations that are inferred from the available specification artifacts.
- The `hi` example was updated to include a `shape.json` file plus a more explicit `spec.md` with invariants, example scenarios, and determinism assumptions.
- The MADE skills in `codex-mee` were updated during the thread to encode the final contract boundaries and synthesis guidance.
- The MADE skills were later updated again so synthesis and implementation treat existing generated code as replaceable output rather than a source of requirements.

## Key Claims

- `shape.json` should preserve structural and type-level contracts, not runtime example scenarios.
- Deterministic testing does not require tests to be encoded in JSON if the prose specification is precise and explicit enough.
- Behavioral contracts should be written so that generated tests are not guesses.
- Prose behavioral sections should explicitly name the relevant declarations from `shape.json` when they describe obligations of those declarations.
- Broader unit-level behavior can remain in prose, but it is less structurally anchored and therefore should be traced carefully in plans, code, and tests.
- Preserving the specification contract does not mean preserving a particular implementation structure unless the spec or active profiles explicitly require it.
- Existing generated code should not be treated as source intent during synthesis; at most, it can supply patterns that may deserve promotion into specs or profiles.

## Decisions Made

- Keep `shape.json` type-oriented and aligned with the existing `shape.schema.json` model.
- Represent behavioral preservation in `spec.md` as prose invariants, example scenarios, and determinism assumptions, with type-related structure staying in `shape.json` unless extra prose is genuinely needed.
- Allow prose sections to be grouped by declared subjects from `shape.json`, and encourage exact subject naming when behavioral statements apply to those declarations.
- Allow broader unit-level behavioral headings when needed, but treat them as requiring explicit traceability during synthesis and review.
- Update the MADE skill guidance so `specify` explicitly asks for prose sections that support deterministic testing and subject-based organization.
- Update MADE synthesis and review guidance so plans and reviews must trace behavioral requirements, especially when they are not directly anchored to `shape.json`.
- Update MADE router, specify, synthesize, and implement guidance so agents preserve contracts but synthesize implementation design unless specs or profiles explicitly constrain it.
- Treat the adoption of Effect and `@effect/cli` for CLI containers as a profile concern rather than a specification concern.
- Treat synthesis as regeneration from MADE source artifacts rather than adaptation to incidental generated code.
- Report reusable patterns observed in generated code as candidate specification or profile changes instead of silently preserving them as plan constraints.

## Open Questions

- Whether a separate structured behavioral artifact should exist in the future if prose proves too ambiguous in practice.
- How strictly downstream stages should require traceability from generated tests back to named scenarios in `spec.md`.
- How much additional prose should be added to reusable profiles such as `effect/package` before synthesis becomes reliably deterministic for richer Effect patterns.

## Items Needing Verification

- Whether the existing `shape.schema.json` is stable enough to be treated as the canonical long-term boundary for `shape.json`.
- Whether the strengthened prose structure is sufficient in practice for consistently deterministic generation across more complex examples.
- Whether the updated skill guidance is enough to prevent agents from over-preserving incidental implementation patterns during synthesis.
- Whether the regeneration-first guidance is sufficient to keep future synthesis passes from anchoring themselves to the current generated output.

## Related Topics

- MADE `specify` activity
- `shape.json` contract boundaries
- deterministic test generation
- behavioral specifications
- synthesis and review traceability
- contract preservation versus implementation synthesis
- profile-driven implementation style
- Effect CLI profile composition
- regeneration-first synthesis
- generated output versus source intent

## Exact Excerpts

- "`shape.json` would be more about the types that we need to preserve"
- "tests could be written as invariants, type constraints, and example scenarios in prose"
- "if we define behavior for something not declared in `shape.json`, then it is more open to interpretation during synthesis, but review should try to ensure that it is traceable"
