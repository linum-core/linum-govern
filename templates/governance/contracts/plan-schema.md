# Contract: Plan Schema

> Guided template. Every plan produced by `plan-orchestrator` must satisfy this schema.
> See `plans/PLAN-TEMPLATE.md` for the fillable form.

## Frontmatter
```yaml
id: PLAN-NNN
topic: <kebab-topic>
status: draft | approved | done
created: <YYYY-MM-DD>
hash: <content-hash, set on approval>
```

## Required sections
1. **Context** — why this change; problem/need; intended outcome.
2. **Goals** and **Non-Goals**.
3. **Scope** — affected areas; what to read; docs to create; sub-plans if any.
4. **Risks** and **Dependencies**.
5. **Architecture impact** — boundaries/coupling/SoC assessment.
6. **Validation plan** — deterministic commands + crucial agent checks.
7. **Critical files** — those that will trip the approval gate.
8. **Rollback** considerations.
9. **Subtasks** — deterministic, with dependency/wave + assigned `lg-*` agent + required
   validation.

{{PLAN_SCHEMA_OVERRIDES}}
