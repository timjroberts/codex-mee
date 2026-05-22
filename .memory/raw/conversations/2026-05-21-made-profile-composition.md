---
participants:
  - timjroberts
  - ai
status: ingested
---
# MADE Profile Composition

**Date**: 2026-05-21  
**Participants**: Tim Roberts, AI agent  

## Summary

The conversation reviewed the proposed MADE layout described in `.memory/raw/made.md` against an example `.made`
directory in another repository. The assessment was that the overall direction is sound: separating platform-neutral
specifications from platform-specific profiles is a strong foundation, and the current layout is light enough to be
usable for simple cases.

The discussion then focused on profile composition, using the separation between base packaging concerns,
TypeScript augmentation, and stack-level composite profiles as the concrete example. The conclusion was that
splitting base capabilities from augmenting capabilities is the right design choice, and that ordering constraints
such as `runsAfter` are useful but insufficient on their own.

The preferred direction is to model profiles as a dependency graph with distinct semantics for inclusion,
requirements, and execution order, plus explicit ownership or extension rules for generated artifacts.

The conversation then moved from design discussion into implementation. A new local `made` plugin and skill suite was
created in `codex-mee`, organized around MADE activities, and exercised against the `aimee` example repository. The
example `hello-world` software system and `hi` container were successfully synthesized into `.made/plan` artifacts and
then implemented into a working Node.js + TypeScript package structure. The result demonstrated that a fully
generated software system could be produced from a very small platform-neutral specification combined with
platform-specific profiles.

The conversation continued after the first generation pass with a refinement of the `nodejs_typescript/cli_app`
profile. That profile now explicitly requires a library `src/index.ts`, a binary entrypoint `src/bin.ts`, and a
`package.json#bin` mapping to the packed binary output. The `hi` container was then re-synthesized and regenerated to
match the stronger CLI contract, and the rebuilt package again passed `pnpm build` and `pnpm test`.

## Assumptions

- The example `.made` directory in the `aimee` repository reflects the intended direction for MADE rather than a
  throwaway experiment.
- Profiles may need to compose beyond the simple examples already present, for example combining runtime, language,
  packaging, testing, and application-style concerns.

## Facts

- The MADE proposal in `.memory/raw/made.md` defines a nested `spec/` structure rooted at `.made`, with `spec.md`
  files and optional `shape.json` model files at software system, container, and component levels.
- The proposal describes synthesized `plan.md` and `outline.md` artifacts as outputs of the `synthesizing`
  activity.
- The example `hello-world` specification in `aimee/.made/spec/hello-world/spec.md` uses YAML front matter with
  `type: software_system` and `profile: [nodejs]`.
- The example profile set evolved during the discussion to separate Node.js concerns from TypeScript concerns.
- The example `nodejs/package` profile applies to `container`.
- The example `typescript/package` profile applies to `container`, requires `nodejs/package`, and runs after
  `nodejs/package`.
- The example profile set now includes a `nodejs_typescript` stack profile and a `nodejs_typescript/cli_app`
  specialization.
- A local `made` plugin was created in `codex-mee` with activity-oriented skills including `made`, `generate`,
  `synthesize`, `implement`, `review`, `specify`, and `schedule`.
- The MADE synthesis flow now writes `plan.md` and `outline.md` artifacts into `.made/plan` using a hierarchy that
  mirrors `.made/spec`.
- The `aimee` example repository was used as a proving ground for the first end-to-end generation pass.
- The `hello-world/hi` example was successfully synthesized and then implemented into a working Node.js + TypeScript
  package layout.
- The generated `aimee` package built successfully with `pnpm build`.
- The generated `aimee` package tests passed successfully with `pnpm test`.
- The `nodejs_typescript/cli_app` profile was later updated to define a clearer CLI structure:
  library implementation in `src/index.ts`, binary entrypoint in `src/bin.ts`, and `package.json#bin` targeting the
  packed binary output.
- The `hello-world/hi` container was re-synthesized and regenerated to match that updated CLI profile.
- The rebuilt `hello-world/hi` package again passed `pnpm build` and `pnpm test`.
- The packed output layout under `dist/dist/...` is intentional because `publishConfig.directory` points package
  publishing at the outer `dist` folder.

## Key Claims

- The current MADE layout is plausible and does not need a redesign before further exploration.
- The main unresolved design problem is not directory layout but lifecycle semantics, especially profile composition
  and regeneration behavior.
- Separating `nodejs/package` from `typescript/package` is a good modeling choice because it distinguishes a base
  container capability from a TypeScript augmentation.
- `runsAfter` helps enforce deterministic ordering, but the more important concept is dependency or requirement
  semantics.
- Profile composition should be treated as a DAG with explicit rules for:
  inclusion, validation requirements, sequencing, and artifact ownership.
- `includes` and `requires` are intentionally different:
  `includes` expresses composition from the parent profile's point of view, while `requires` expresses validity
  constraints from the dependent profile's point of view.
- `runsAfter` must not activate profiles. It only constrains ordering among profiles that are already active in the
  resolved graph.
- `requires` should imply execution precedence even if `runsAfter` is omitted.
- Synthesis should produce a detailed `plan.md` that a less capable implementation model can follow mechanically,
  plus a higher-level `outline.md`.
- The combination of a tiny platform-neutral spec and platform-specific profiles is sufficient to generate a working
  software system for the tested example.
- Profile refinements can be validated by re-synthesizing and regenerating a proving-ground container, rather than
  reasoning about the profile only in the abstract.

## Decisions Made

- Capture the durable recommendation that MADE profile composition should distinguish:
  `includes`, `requires`, and `runsAfter`, with separate semantics for graph expansion and ordering.
- Keep the current direction of separating Node/package concerns from TypeScript concerns rather than collapsing them
  into a single monolithic profile.
- Use a stack-level composite profile such as `nodejs_typescript` to express policy about the intended Node.js +
  TypeScript combination, rather than burying that policy in a lower-level app profile.
- Treat artifact merge and ownership rules as a first-class design concern for MADE, especially where multiple
  profiles affect files such as `package.json`.
- Organize the `made` plugin around MADE activities rather than one undifferentiated skill.
- Treat `generate` as the parent activity for `synthesize`, `implement`, and `review`.
- Write synthesized planning artifacts into `.made/plan` using a hierarchy that mirrors `.made/spec`.
- Treat `plan.md` as the detailed execution contract for `implement`, including phased work, target file paths, and
  file-by-file change instructions.
- Allow synthesis to ask clarifying questions and suggest specification changes instead of silently compensating for
  underspecified inputs.
- Treat `nodejs_typescript/cli_app` as a profile that explicitly separates library code from the binary entrypoint.

## Open Questions

- What exact front matter schema should MADE use for profile composition metadata?
- How should profiles declare ownership over specific files, JSON keys, or generated regions within files?
- How should regeneration interact with handwritten code or intentional local modifications?
- What should the `scheduling` activity do concretely, and how should it determine regeneration order and scope?
- What additional CLI conventions should `nodejs_typescript/cli_app` imply beyond the now-agreed split between
  `src/index.ts`, `src/bin.ts`, and `package.json#bin`?

## Items Needing Verification

- Whether the nested `spec/.../spec/...` directory pattern remains ergonomic at larger scale with many components.
- Whether profile composition can remain understandable without introducing an explicit machine-readable manifest in
  addition to prose `profile.md` files.
- Whether the proposed ownership model for generated artifacts is sufficient for real-world files that are modified by
  several profiles.
- Whether the current synthesis and implementation contracts remain robust when example specs become more complex than
  the minimal `hello-world` / `hi` proving ground.

## Related Topics

- MADE
- profile composition
- code generation pipeline
- specification-driven development
- regeneration safety
- artifact ownership
- scheduling activity
- activity-oriented skill design
- synthesis artifacts
- implementation contracts
- generated TypeScript CLI packages

## Exact Excerpts

- "The main design concern is not the layout, it’s the lifecycle contract."
- "runsAfter helps, but only as one part of composition. It solves ordering, not meaning."
- "The preferred direction is to model profiles as a dependency graph with distinct semantics for inclusion,
  requirements, and execution order, plus explicit ownership or extension rules for generated artifacts."
- "`includes` is composition from the parent profile's point of view."
- "`requires` is dependency from the child profile's point of view."
- "`runsAfter` would be used only to enforce order."
- "We now have a fully generated software system that came from the combination of a platform neutral specifcation and
  a platform specific profile."
- "The total size of the specification is 2 lines (+ some metadata)!"
- "The nested layout under `dist/dist/...` is what becomes packaged and released when we eventually run `pnpm pack`."
