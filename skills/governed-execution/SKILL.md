---
name: governed-execution
description: Execute an approved linum-govern plan — decompose into parallel waves, dispatch bundled lg-* specialists in subdivided context, run deterministic + crucial validation, loop on failure, and route docs governance + delivery. Use when /build runs or the tasks-orchestrator executes a plan.
---

# Governed Execution

Drives the execution half of the flow engine `docs/LINUM-GOVERN-ARCH.md`.

## Procedure
1. **Precondition** — require an approved-plan marker in `.claude/linum-govern/state/`.
   Otherwise instruct `/govern approve`.
2. **Decompose** the plan into deterministic subtasks. Build the dependency graph, group
   independent subtasks into **parallel waves**, and define validation order + review
   checkpoints.
3. **Assign + dispatch** each subtask to the matching bundled `lg-*` specialist, EACH IN
   ITS OWN SUBAGENT context. State the validation each subtask must run.
4. **Collect** implementations back at the orchestrator.
5. **Deterministic validation** — invoke the `deterministic-validation` skill. On failure,
   loop to step 2/3; if scope broke, escalate to a new plan via `governed-planning`.
6. **Crucial validation** — dispatch relevant `lg-*` agents (architecture, seo, a11y,
   tests, security) per implementation.
7. **Dev validation** — AskUserQuestion to confirm behavior.
8. **Docs governance** — invoke the `docs-governance` skill.
9. **Delivery** — the delivery gate `ask`s until evidence + architecture + docs are
   complete. Surface what is missing.

## Invariants
- Dispatch only to bundled `lg-*` agents; never host-repo agents.
- Read every command/glob from `config.json`.
- Subdivide execution to subagents to protect the context window.
