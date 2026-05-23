---
name: generate
description: |
  Drive the MADE generation pipeline for a target unit by coordinating synthesis, implementation, and review. Use
  when the user wants to take an existing specification and profile set through code generation.
---

# Generate

Use this skill for the `generate` activity in MADE.

This activity is the parent pipeline for:

- `synthesize`
- `implement`
- `review`

## Purpose

Turn an existing MADE specification and resolved profile set into generated code with an explicit design trail.

Generated code is downstream output, not upstream intent. The generation pipeline should be willing to regenerate a
unit from its MADE source artifacts rather than quietly adapting itself to incidental details in the current output.

## Preconditions

Before starting generation, confirm that:

- the target unit is clear
- the relevant `spec.md` exists
- any relevant `shape.json` exists or is known to be unnecessary
- the active profiles for the target unit are identifiable
- the synthesized artifacts for the target unit can be written under `.made/plan` in a hierarchy that mirrors
  `.made/spec`

If these conditions are not met, route back to `specify` rather than improvising around missing source intent.

## Pipeline

### 1. Synthesizing

Produce planning artifacts for one generation unit at a time:

- `plan.md`
- `outline.md`

Write these artifacts under `.made/plan` in the path corresponding to the target unit in `.made/spec`.

The plan should explain:

- which spec files were consumed
- which shapes were consumed
- which profiles were active
- what code and tests should be generated
- what constraints and invariants must be preserved
- what, if anything, was observed in existing generated code that should instead be promoted into the spec or profiles

### 2. Implementing

Consume the approved plan and generate or update code accordingly.

Implementation should stay traceable to:

- the target spec
- the target shapes
- the active profiles
- the generated plan

Existing generated code may be reused or rewritten pragmatically during implementation, but it must not become an
unspoken source of requirements.

### 3. Reviewing

Review the generated output for:

- conformance to spec and profile intent
- drift from the synthesized plan
- missing tests or behavioral gaps
- regeneration hazards or ownership ambiguity

## Output Discipline

- Prefer one target unit per generation pass.
- Do not skip synthesis when the design remains ambiguous.
- Do not skip review when code generation materially changed behavior or structure.
- If existing generated code reveals patterns that should survive regeneration, surface them as proposed spec/profile
  changes instead of treating them as implicit constraints.
- If the user only asks for one sub-activity, use the corresponding dedicated skill directly.
