---
name: governed-planning
description: The linum-govern planning lifecycle — CONTEXT LOADING -> GRILL-WITH-DOCS -> ARCHITECTURE VALIDATION -> approvable plan. Use when planning any code change under governance, driven by the plan-orchestrator or the /plan command.
---

# Governed Planning

Drives the planning half of the flow engine `docs/LINUM-GOVERN-ARCH.md`. Produces an
approvable governed plan; never implements.

## Procedure

1. **Context loading.** Read `.claude/linum-govern/docs/{system,architecture,rules,workflows,contracts}`
   and the repo structure. If `.claude/linum-govern/config.json` is absent, stop and tell
   the dev to run `/init-linum`.
2. **Deep discovery.** Invoke the `grill-with-docs` skill. Capture scope, Goals, Non-Goals,
   critical files, execution-flow map, validation plan, code-pattern map, and specialist
   findings (gathered via `lg-*` subagents).
3. **Architecture validation.** Invoke the `architecture-validation` skill. On violation,
   STOP, explain, propose alternatives.
4. **Resolve uncertainty.** Every uncertainty becomes an AskUserQuestion to the dev before
   finalizing. Never assume critical architecture decisions.
5. **Write the plan.** `.claude/linum-govern/docs/plans/PLAN-NNN-<topic>.md` (`status:
   draft`) from `templates/governance/plans/PLAN-TEMPLATE.md`, including goal, scope,
   affected areas, Goals/Non-Goals, risks, dependencies, architecture impact, validation
   plan, rollback, critical files, and a deterministic subtask outline.
6. **Hand off** for review / approval via `/govern approve <plan>`.

## Invariants
- Crucial-point investigation runs in subagents to protect context.
- Dispatch only to bundled `lg-*` agents.
- File references use inline code, never markdown-link imports.
