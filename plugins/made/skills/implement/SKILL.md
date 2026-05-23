---
name: implement
description: |
  Implement or regenerate code from MADE plans. Use when the user wants generated or updated code that follows an
  approved `plan.md` and remains aligned with specifications, shapes, and profiles.
---

# Implement

Use this skill for the `implement` activity in MADE.

## Inputs

Prefer to work from:

- an approved `plan.md`
- the corresponding `outline.md` when useful
- the relevant specs, shapes, and active profiles

## Task

Generate or update code so that it conforms to the plan and remains faithful to the specification.

## Rules

- Follow `plan.md` when it exists.
- Treat `plan.md` as the detailed execution contract produced by `synthesize`.
- If the plan conflicts with the spec, treat the spec as authoritative and surface the conflict.
- Do not introduce ad hoc implementation drift unless the user explicitly approves it.
- Preserve the specified contracts, but treat unconstrained implementation details as design choices already delegated
  to synthesis and plan authorship.
- Default to regeneration thinking: existing generated code may be rewritten, replaced, or structurally reorganized if
  that is what the plan calls for.
- Keep generated outputs clearly separated from MADE source artifacts.
- If a requested code fix belongs in the spec, shape, or profile, update those artifacts first or explain why not.
- Do not preserve incidental patterns from existing generated code unless they are required by the spec, shape,
  active profiles, or synthesized plan.
- Execute the work phase by phase when the plan is structured that way.

## Verification

Before concluding:

- run relevant tests when feasible
- check that generated code still reflects stated constraints and invariants
- note any gaps where verification could not be completed
