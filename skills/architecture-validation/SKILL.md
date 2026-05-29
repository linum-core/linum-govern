---
name: architecture-validation
description: Validate a planned or implemented change against architectural governance — boundaries, coupling, separation of concerns, scalability, maintainability, security, observability, performance. Use during planning and before delivery; stops the flow on violation.
---

# Architecture Validation

Implements stage 2.3 of the flow engine `docs/LINUM-GOVERN-ARCH.md`. Validates against the
repo's `.claude/linum-govern/docs/architecture/` and `rules/`.

## Checklist
- **Boundaries** — does the change respect module / layer boundaries?
- **Coupling** — does it introduce hidden coupling or cross-layer leaks?
- **Separation of concerns** — one responsibility per unit?
- **Scalability** — does it hold under growth (data, traffic, team)?
- **Maintainability** — file/function sizes, naming specificity, typing, duplication?
- **Security** — secrets, input validation at boundaries, authz?
- **Observability** — is the change debuggable (structured logs where relevant)?
- **Performance** — obvious regressions (N+1, blocking, oversized bundles)?
- **Consistency** — matches existing patterns documented in `docs/architecture/`?

## Outcome
- **Clean** -> attach an architecture-impact note to the plan and proceed.
- **Violation** -> STOP. Explain the specific violation (offending value + expected shape),
  then propose 2-3 alternatives and AskUserQuestion. Do not proceed until resolved.

For deep audits, dispatch `lg-architect` (and `lg-security` for security-sensitive changes)
as subagents.
