# Workflow: Build

> How `/build` runs for `{{REPO_NAME}}`. Owner: `tasks-orchestrator` via
> `governed-execution`.

1. Require an approved-plan marker (else `/govern approve`).
2. Decompose into deterministic subtasks; group into parallel waves.
3. Dispatch each subtask to a bundled `lg-*` specialist in its own subagent context.
4. Deterministic validation (commands from `config.json`); loop on failure; escalate to a
   new plan if scope breaks.
5. Crucial validation via relevant `lg-*` agents.
6. Dev validation (AskUserQuestion).
7. Docs governance (`docs-standard-validator`).
8. Delivery gate ask until evidence + architecture + docs complete.
