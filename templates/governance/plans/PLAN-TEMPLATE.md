---
id: PLAN-NNN
topic: <kebab-topic>
status: draft
created: <YYYY-MM-DD>
hash:
---

# PLAN-NNN — <Title>

## Context
<Why this change is being made — the problem/need, what prompted it, the intended outcome.>

## Goals
- <goal>

## Non-Goals
- <explicitly out of scope>

## Scope
- Affected areas: <...>
- What to read: <files/docs>
- Docs to create/update: <...>
- Sub-plans (if decomposed): <...>

## Risks
- <risk + mitigation>

## Dependencies
- <internal/external>

## Architecture impact
- Boundaries / coupling / SoC: <assessment>
- Scalability / maintainability / security / observability / performance: <notes>

## Validation plan
- Deterministic: <commands from config.json>
- Crucial: <which lg-* agents validate what>
- Manual: <browser/devtools steps if any>

## Critical files (approval gate)
- <glob/path>

## Rollback
- <how to revert safely>

## Subtasks (deterministic, waved)
| # | Subtask | Wave | Owner (lg-*) | Required validation | Depends on |
|---|---------|------|--------------|---------------------|------------|
| 1 | <...>   | 1    | lg-frontend  | lint, typecheck     | -          |
