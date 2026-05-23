---
name: specify
description: |
  Refine and elaborate platform-neutral MADE specifications, shapes, and profiles in a repository-local `.made`
  workspace. Use when the user wants to define or update the intent, constraints, invariants, tests, or boundaries
  of a software system, container, or component.
---

# Specify

Use this skill for the `specify` activity in MADE.

## Scope

Work primarily in:

- `.made/spec/**/*`
- `.made/profile/**/*`

Create or refine:

- `spec.md`
- `shape.json`
- profile definitions

## Goals

- Make intent explicit.
- Clarify system, container, and component boundaries.
- Capture constraints and invariants in a form later activities can preserve.
- Express tests as behavioral expectations rather than implementation snapshots.
- Keep structural contracts in `shape.json` and behavioral contracts in `spec.md`.
- Leave room for synthesis to design the implementation unless a design choice is itself part of the intended
  contract.

## Rules

- Keep specifications platform-neutral unless the artifact is explicitly a platform profile.
- Prefer concise front matter and precise prose.
- Treat `shape.json` as a contract, not a loose suggestion.
- Use `shape.json` for preserved types, functions, parameters, returns, and thrown errors rather than runtime examples.
- Avoid smuggling implementation details into a spec unless they are genuine constraints.
- Do not freeze a particular implementation strategy in the spec unless preserving that strategy is an explicit goal.
- When an invariant, constraint, or scenario refers to a declared function, method, type, field, or error, name that
  declaration exactly as it appears in `shape.json`.
- Use `shape.json` to define the structural subject and `spec.md` to define the behavioral obligations of that subject.
- Do not duplicate full type structure in prose unless the behavioral point cannot be understood without it.
- When several behavioral statements apply to the same declared subject, prefer grouping them under a subsection such
  as `## \`greet\`` rather than repeating the subject inline for every bullet.
- Prefer behavioral statements that are anchored to declared subjects from `shape.json` when possible.
- Broader unit-level behavior that is not attached to a declaration in `shape.json` is allowed, but it is more open to
  interpretation during synthesis and should therefore be written with especially clear expected outcomes.
- Write behavioral expectations in prose using explicit sections for `Invariants`, `Type Constraints`, `Example Scenarios`,
  and `Determinism Assumptions` whenever the unit has observable behavior.
- These sections may be omitted or merged when they would be empty or duplicative, but when used they may contain
  subsections for declared subjects from `shape.json` and clear headings for broader unit-level behavior when needed.
- Make example scenarios exact enough that downstream test generation is deterministic rather than inferred loosely.
- When editing profiles, keep composition metadata machine-usable.

## Output

A good specify result leaves later activities with:

- a clear target unit
- explicit constraints and invariants
- enough behavioral examples or tests to guide generation
- no ambiguity about boundaries that would materially affect synthesis

Use [spec.md](assets/spec.md) as the default shape for behavioral specification unless the repository already defines a
more specific convention.
