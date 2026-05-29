---
description: Tasks Orchestrator — decompose an approved plan into waves, dispatch bundled specialists, run deterministic + crucial validation, govern docs, deliver
argument-hint: "[plan id, defaults to latest approved]"
---

Invoke the **Tasks Orchestrator builder** for plan: `$ARGUMENTS` (default: latest approved).

Delegate to the `tasks-orchestrator` agent. It MUST follow the execution half of the flow
engine at `${CLAUDE_PLUGIN_ROOT}/docs/LINUM-GOVERN-ARCH.md`:

1. **Precondition** — refuse unless an approved-plan marker exists in
   `.claude/linum-govern/state/` for the target plan (offer `/govern approve` otherwise).
2. **Decompose** into deterministic subtasks: dependency graph, safe parallelism (waves),
   validation order, review checkpoints.
3. **Assign** each subtask to a bundled `lg-*` specialist, EACH IN ITS OWN SUBAGENT context.
   Declare the validation each subtask must run. Never dispatch to host-repo agents.
4. **Execute** -> return implementations to the orchestrator.
5. **Deterministic validation** — run only the commands in
   `.claude/linum-govern/config.json`; analyze; record evidence in `state/`. On failure,
   loop (escalate to a new plan via `/plan` if scope broke).
6. **Crucial validation** — dispatch the relevant `lg-*` agents (architecture, seo, a11y,
   tests, security) per implementation.
7. **Dev validation** — AskUserQuestion to confirm behavior.
8. **Docs governance** — `docs-standard-validator` updates skills/rules/README/contracts.
9. **Delivery gate** — the delivery gate `ask`s on commit/PR until evidence + architecture +
   docs are complete.
