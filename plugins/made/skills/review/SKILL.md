---
name: review
description: |
  Review MADE plans and generated outputs for conformance. Use when the user wants to verify that specifications,
  profiles, plans, and generated code still agree.
---

# Review

Use this skill for the `review` activity in MADE.

## Purpose

Review MADE artifacts for drift, defects, and mismatches across the pipeline.

## Focus Areas

Prioritize:

- spec/profile/shape mismatches
- cases where generated tests do not clearly cover stated invariants or example scenarios
- cases where unit-level behavior not anchored to `shape.json` lacks clear traceability into plans, code, or tests
- violations of constraints or invariants
- missing traceability between plan and implementation
- unresolved ownership or regeneration ambiguity
- behavioral regressions and missing tests

## Inputs

Review against:

- relevant `spec.md`
- relevant `shape.json`
- active profiles
- `plan.md` and `outline.md` where present
- generated code and tests

## Output

Default to a code-review mindset:

- findings first
- concrete references where possible
- residual risks and verification gaps called out explicitly

If no findings are discovered, say so plainly and note any remaining uncertainty.
