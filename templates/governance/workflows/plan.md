# Workflow: Plan

> How `/plan` runs for `{{REPO_NAME}}`. Owner: `plan-orchestrator` via `governed-planning`.

1. Context loading from `.claude/linum-govern/docs/`.
2. Grill-With-Docs deep discovery (scope, goals/non-goals, critical files, validation plan,
   patterns, `lg-*` subagent investigations).
3. Architecture validation; stop on violation.
4. Resolve every uncertainty via AskUserQuestion.
5. Write `plans/PLAN-NNN-<topic>.md` (draft) from `plans/PLAN-TEMPLATE.md`.
6. Hand off for `/govern approve`.

No implementation here. Plan gate keeps edits ask-gated until approval.
