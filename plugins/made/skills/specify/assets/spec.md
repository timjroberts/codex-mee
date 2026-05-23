---
type: [software_system|container|component]
profile:
  - example/profile
---
Brief intent statement.

## Invariants

- State durable behavioral truths that must remain true after regeneration.
- When an invariant is about a declared function, method, type, field, or error, name it exactly as it appears in
  `shape.json`.

### `exampleSubject`

- State subject-specific invariants here when grouping improves clarity.

### broader unit behavior

- Use a clear heading like this only when the behavior is about the unit as a whole rather than a declaration from
  `shape.json`.
- Write expected outcomes precisely because this kind of behavior is more open to interpretation during synthesis.

## Type Constraints

- State type-level behavioral constraints that complement, but do not duplicate, `shape.json`.
- Refer to the relevant declarations from `shape.json` by name.

### `exampleSubject`

- Add subject-specific type-related behavioral notes only when they add information not already carried by `shape.json`.

## Example Scenarios

- Given ...  
  Expect ...  
- Name the relevant declared subject from `shape.json` when the scenario is attached to a specific function, method,
  type, or error behavior.

### `exampleSubject`

- Given ...  
  Expect ...

### broader unit behavior

- Given ...  
  Expect ...  

## Determinism Assumptions

- State any fixed assumptions required for deterministic verification, such as time, randomness, locale, ordering,
  environment variables, or normalized output formatting.
