---
name: made
description: |
  Drive specification-first software work using a repository-local `.made` workspace. Use when the user wants to
  route work across MADE activities for a system, container, or component, including specify, generate, schedule,
  synthesize, implement, and review.
---

# MADE

Use this skill as the top-level router for a `.made` workspace in Model-Agentic Driven Engineering. The purpose of
this skill is to identify the user's intended MADE activity, gather the minimum context needed for that activity, and
then follow the corresponding workflow.

## Workspace

Treat `.made` at the repository root as the authoritative workspace when it exists. Use this structure:

```text
.made/
├── plan/
│   └── ...
├── profile/
│   └── ...
└── spec/
    └── ...
```

When the workspace does not exist and the user asks to start a MADE workflow, create the minimum required structure
for the requested task instead of scaffolding speculative files.

## Core Rules

- Specifications are the source of truth. Prefer changing `.made` artifacts over patching generated code directly.
- Keep prose specifications focused on intent, constraints, invariants, and tests rather than implementation detail.
- Treat `shape.json` files as architectural contracts. Plans and generated code must preserve them.
- Treat `shape.json` as the preserved structural/type contract and `spec.md` as the preserved behavioral contract.
- Preserve the contracts described by specs and profiles, but synthesize the implementation design unless those
  artifacts explicitly constrain it.
- Distinguish repository-owned source artifacts from generated outputs. Do not blur them.
- If the user asks for a bug fix in generated code, first check whether the fix belongs in the relevant MADE spec,
  shape, or profile.

## Routing

Map the user's request to one MADE activity:

- `specify`: define or refine platform-neutral specs, shapes, or profiles
- `generate`: coordinate the generation pipeline for a target unit
- `schedule`: determine affected units, dependency scope, and execution order
- `synthesize`: turn approved specs and profiles into `plan.md` and `outline.md`
- `implement`: generate or update code from a plan
- `review`: verify that plans and generated outputs conform to specs and profiles

If the request spans several activities, handle them in pipeline order and keep the boundaries explicit.

### Activity Boundaries

- `specify` produces or refines the source artifacts that later activities depend on.
- `generate` groups the downstream pipeline of synthesize, implement, and review.
- `schedule` determines what should happen next, in what scope, and in what order.
- `synthesize` produces design artifacts for a specific unit of generation.
- `implement` consumes design artifacts and produces code.
- `review` checks conformance and flags drift, defects, or ambiguity.

Do not collapse these activities into a single undifferentiated workflow when the user is clearly asking for one
stage of the MADE pipeline.

### Routing Hints

Use the mirrored `.made/spec` and `.made/plan` hierarchies as routing hints.

- If the user is changing intent or source constraints, route to `specify`.
- If the user wants generation for a target unit and no corresponding plan artifacts exist yet, route to
  `synthesize`.
- If relevant plan artifacts exist and the user wants code generation or regeneration, route to `implement`.
- If the user wants validation of generated outputs against plans or specs, route to `review`.

Plan presence is only a routing hint, not proof of freshness. When staleness matters, compare the plan against the
current spec, shape, and profile inputs rather than assuming an existing plan is current.

## Shared Composition Rules

Profile composition semantics apply across scheduling, synthesis, implementation, and review:

- `includes` is composition from the parent profile's point of view.
- `requires` is dependency from the child profile's point of view.
- `runsAfter` constrains ordering only and must not activate profiles.
- `requires` implies precedence even if `runsAfter` is omitted.

When resolving profiles:

1. Start from the profiles explicitly selected for the target unit.
2. Expand `includes` transitively.
3. Expand `requires` transitively.
4. Validate applicability, missing dependencies, and cycles.
5. Apply `runsAfter` only across the already active profile set.
6. Ignore or warn on `runsAfter` references to inactive profiles, but do not activate them.

## Output Discipline

When editing MADE assets:

- change the narrowest artifact that correctly captures intent
- preserve existing terminology unless the user is redefining it
- avoid duplicating the same rule across spec, profile, and plan unless it serves a different purpose in each place

When the user's requested activity is clear, prefer the dedicated MADE activity skill over putting all instructions in
this router skill.
