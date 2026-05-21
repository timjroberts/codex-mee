---
last_updated: 2026-05-21
---
# MADE Aimee Proving Ground

## Summary
The `aimee` repository served as the first proving ground for the local MADE workflow. It demonstrated that a tiny platform-neutral spec combined with platform-specific profiles could synthesize plans and generate a working Node.js + TypeScript software system. (source: conversations/2026-05-21-made-profile-composition.md)

### Sources
- conversations/2026-05-21-made-profile-composition.md

---

## Example Scope

The example used the `hello-world` software-system spec and its `hi` container spec in `aimee/.made/spec`. The resulting generated package was a simple greeting CLI implemented as a Node.js + TypeScript package. (source: conversations/2026-05-21-made-profile-composition.md)

The conversation explicitly highlighted the small size of the platform-neutral spec, describing it as "2 lines (+ some metadata)". That compactness was treated as a meaningful demonstration of the leverage provided by the profile system. (source: conversations/2026-05-21-made-profile-composition.md)

## What Was Proven

The proving ground established the following:

- `.made/plan` synthesis artifacts can be generated from the spec hierarchy.
- `plan.md` can drive an implementation pass that creates a working project structure.
- The generated `aimee` package built successfully with `pnpm build`. (source: conversations/2026-05-21-made-profile-composition.md)
- The generated `aimee` package tests passed successfully with `pnpm test`. (source: conversations/2026-05-21-made-profile-composition.md)

This makes the current MADE design more than a paper workflow: there is now a concrete example showing the end-to-end path from spec plus profiles to generated working code. (source: conversations/2026-05-21-made-profile-composition.md)

## Remaining Questions

The exercise also exposed open issues, especially around CLI profile conventions such as `package.json#bin`, executable entrypoint shape, and how much behavior should be stated directly in the spec versus inferred from profiles. (source: conversations/2026-05-21-made-profile-composition.md)

## Related Pages

- [MADE](./made.md)
- [MADE Generation Pipeline](./made-generation-pipeline.md)
