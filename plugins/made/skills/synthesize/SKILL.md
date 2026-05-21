---
name: synthesize
description: |
  Synthesize MADE implementation plans from specifications, shapes, and profiles. Use when the user wants `plan.md`
  and `outline.md` artifacts for a system unit before code generation begins.
---

# Synthesize

Use this skill for the `synthesize` activity in MADE.

## Inputs

Gather the minimum required context:

- the target system, container, or component
- relevant `spec.md`
- relevant `shape.json`
- resolved active profiles
- the mirrored output location for the target unit under `.made/plan`

## Task

Produce design artifacts for one generation unit at a time.

Create:

- `plan.md`: detailed implementation plan
- `outline.md`: concise review-oriented summary

Use [plan.md](assets/plan.md) and [outline.md](assets/outline.md) as the default artifact templates unless the
repository already defines a more specific convention.

Default artifact placement uses a hierarchy under `.made/plan` that mirrors the target unit's path under
`.made/spec`.

Example:

```text
.made/spec/hello-world/spec/hi/spec.md
.made/plan/hello-world/plan/hi/plan.md
.made/plan/hello-world/plan/hi/outline.md
```

## Plan Requirements

Each synthesized plan should name:

- the specification files consumed
- the shapes consumed
- the active profiles
- constraints and invariants that must be preserved
- assumptions or unresolved questions that materially affect implementation

The `plan.md` artifact is the detailed implementation contract for the `implement` activity. Write it so a less
capable model can follow it mechanically and still make the right code changes.

The plan should include:

- concrete target file paths for source, test, and support files
- whether each file is created, updated, moved, or left untouched
- the intended responsibility of each file after the change
- detailed change instructions for each file
- logical implementation phases that break the work into safe, coherent steps
- explicit testing and verification work

The `outline.md` artifact is the high-level summary of the same work. It should describe the planned structure and
major changes without the full implementation detail needed in `plan.md`.

## Clarifications And Spec Feedback

It is acceptable, and often necessary, to ask the user clarifying questions during synthesis.

Ask clarifying questions when:

- the target behavior is ambiguous
- the spec omits a decision that materially affects code structure
- profile or shape information leaves room for several incompatible implementations
- file placement or ownership is unclear

It is also acceptable to suggest changes to the specification when the current spec:

- is underspecified for safe implementation
- appears internally inconsistent
- pushes accidental implementation detail into the wrong artifact
- would benefit from clearer constraints, invariants, or behavioral tests

Do not silently paper over these problems in the plan. Surface them explicitly.

## Rules

- Respect `shape.json` contracts.
- Keep the plan aligned to spec intent, not incidental implementation habits.
- Be explicit about generated outputs and ownership boundaries.
- Prefer one plan per unit rather than a vague cross-cutting mega-plan.
- If artifact placement is not already defined, default to writing `plan.md` and `outline.md` into the mirrored
  location under `.made/plan`.
- Organize implementation work into logical phases that the `implement` activity can execute in order.
- Prefer precise file-by-file instructions over vague architectural prose when writing `plan.md`.
