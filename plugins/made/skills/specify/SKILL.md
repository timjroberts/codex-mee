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

## Rules

- Keep specifications platform-neutral unless the artifact is explicitly a platform profile.
- Prefer concise front matter and precise prose.
- Treat `shape.json` as a contract, not a loose suggestion.
- Avoid smuggling implementation details into a spec unless they are genuine constraints.
- When editing profiles, keep composition metadata machine-usable.

## Output

A good specify result leaves later activities with:

- a clear target unit
- explicit constraints and invariants
- enough behavioral examples or tests to guide generation
- no ambiguity about boundaries that would materially affect synthesis
