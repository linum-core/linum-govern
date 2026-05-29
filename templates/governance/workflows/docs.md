# Workflow: Docs

> How documentation is governed for `{{REPO_NAME}}`. Owner: `docs-standard-validator` via
> `docs-governance`.

1. Identify required docs for the change (skills, rules, README, contracts).
2. Write/update under `.claude/linum-govern/docs/` (and repo README where relevant).
3. Validate against the local docs standard:
   - Code-related docs in English; WHY over WHAT.
   - File references as inline code, never markdown-link imports.
   - No placeholders left.
4. Dev validates docs (AskUserQuestion).
5. Mark docs complete so the delivery gate can pass.
