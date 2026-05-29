# Rule: Typing

> Enforced by `lg-code-reviewer`; checked by the typecheck validation command.

- Explicit types. No `any`, no untyped public functions.
- Type strictness: {{TYPE_STRICTNESS}}.
- Validate only at system boundaries (user input, external APIs). Trust internal code and
  framework guarantees.
- Inject dependencies via constructor/parameter, not global import, where the language
  supports it.

{{TYPING_OVERRIDES}}
