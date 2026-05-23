---
last_updated: 2026-05-23
---
# MADE Aimee Proving Ground

## Summary
The `aimee` repository served as the first proving ground for the local MADE workflow. It demonstrated that a tiny platform-neutral spec combined with platform-specific profiles could synthesize plans and generate a working Node.js + TypeScript software system. (source: conversations/2026-05-21-made-profile-composition.md)

### Sources
- conversations/2026-05-21-made-profile-composition.md
- conversations/2026-05-22-made-specifying-deterministic-tests.md

---

## Example Scope

The example used the `hello-world` software-system spec and its `hi` container spec in `aimee/.made/spec`. The resulting generated package was a simple greeting CLI implemented as a Node.js + TypeScript package. (source: conversations/2026-05-21-made-profile-composition.md)

The later discussion used this same `hi` example to sharpen the contract boundary between `shape.json` and `spec.md`. The example was updated to include a `shape.json` file plus a more explicit `spec.md` with invariants, example scenarios, and determinism assumptions. (source: conversations/2026-05-22-made-specifying-deterministic-tests.md)

The conversation explicitly highlighted the small size of the platform-neutral spec, describing it as "2 lines (+ some metadata)". That compactness was treated as a meaningful demonstration of the leverage provided by the profile system. (source: conversations/2026-05-21-made-profile-composition.md)

## What Was Proven

The proving ground established the following:

- `.made/plan` synthesis artifacts can be generated from the spec hierarchy.
- `plan.md` can drive an implementation pass that creates a working project structure.
- The generated `aimee` package built successfully with `pnpm build`. (source: conversations/2026-05-21-made-profile-composition.md)
- The generated `aimee` package tests passed successfully with `pnpm test`. (source: conversations/2026-05-21-made-profile-composition.md)
- After refining `nodejs_typescript/cli_app`, the `hi` container could be re-synthesized and regenerated to match the
  stronger CLI contract, and the rebuilt package still passed `pnpm build` and `pnpm test`. (source: conversations/2026-05-21-made-profile-composition.md)

This makes the current MADE design more than a paper workflow: there is now a concrete example showing the end-to-end path from spec plus profiles to generated working code. (source: conversations/2026-05-21-made-profile-composition.md)

## CLI Convention Outcome

The refined `nodejs_typescript/cli_app` profile now expresses a clearer source and packaging contract:

- `src/index.ts` contains library functionality
- `src/bin.ts` contains the `#!/usr/bin/env node` entrypoint
- `package.json#bin` points at the packed binary output

The example also established that the nested `dist/dist/...` packed layout is intentional because publishing is rooted
at the outer `dist` folder via `publishConfig.directory`. (source: conversations/2026-05-21-made-profile-composition.md)

## Remaining Questions

The exercise still leaves open how much additional CLI behavior should be implied by the profile and how much should
be stated directly in the spec, especially around arguments and user-facing behavior. (source: conversations/2026-05-21-made-profile-composition.md)

It also remains unverified whether the strengthened prose structure will remain sufficient for deterministic generation in more complex examples, or whether future MADE iterations will need a more structured behavioral artifact. (source: conversations/2026-05-22-made-specifying-deterministic-tests.md)

## Related Pages

- [MADE](./made.md)
- [MADE Generation Pipeline](./made-generation-pipeline.md)
- [MADE Specification Contracts](./made-specification-contracts.md)
