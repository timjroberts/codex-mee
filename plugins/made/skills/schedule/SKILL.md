---
name: schedule
description: |
  Break down MADE work into an execution schedule by resolving profile dependencies, regeneration scope, and order.
  Use when the user wants to determine what needs to change, what should be regenerated, and in what sequence.
---

# Schedule

Use this skill for the `schedule` activity in MADE.

## Purpose

Translate a requested change into an actionable execution schedule.

## Responsibilities

- Identify the target unit or units affected by the change.
- Resolve the active profile graph for those units.
- Compute the dependency cone for regeneration or follow-on work.
- Order work from prerequisites to dependents.
- Surface ambiguity, missing inputs, or invalid profile composition.

## Profile Resolution

Use these semantics:

- `includes` expands the active set transitively.
- `requires` expands and validates the active set transitively.
- `runsAfter` constrains ordering only within the active set.
- `requires` implies precedence even if `runsAfter` is absent.

Resolver order:

1. start from explicitly selected profiles
2. expand `includes`
3. expand `requires`
4. validate applicability and cycles
5. apply ordering constraints

## Output

Produce a concise schedule or plan that states:

- the unit of change
- the affected units
- the resolved profile set
- the required execution order
- what should be regenerated or reviewed next

If the repository does not yet define formal scheduling artifacts, do not invent heavy machinery. Prefer a compact
plan or explanation.
