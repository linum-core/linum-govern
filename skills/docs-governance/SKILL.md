---
name: docs-governance
description: Create and update documentation as part of delivery — new skills, rules, README additions, contracts — and validate them against the local docs standard. Use after implementation passes validation, before delivery.
---

# Docs Governance

Implements stage 2.11 of the flow engine `docs/LINUM-GOVERN-ARCH.md`.

## Procedure
1. Determine what the change requires to be documented: new skills, rule additions,
   architecture/contract updates, README changes.
2. Write/update those docs under `.claude/linum-govern/docs/` (and the repo's README where
   relevant), following the local docs standard.
3. Dispatch `docs-standard-validator` to validate consistency, completeness, and format
   (including the inline-code file-reference rule — no markdown-link imports).
4. Dev validates the docs (AskUserQuestion).
5. Mark docs complete so the delivery gate can pass.

## Standard
- Code-related docs in English; chat in Portuguese.
- File references as inline code (`path/to/file`), never markdown-link imports.
- Document WHY, not WHAT. Reference issue / commit when a line exists for a specific reason.
- Keep docs consistent with `docs/architecture/` and `rules/`.
