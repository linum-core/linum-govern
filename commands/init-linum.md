---
description: Bootstrap linum-govern governance into the current repository (scan, generate governance docs, wire CLAUDE.md/AGENTS.md/.cursorrules, migrate legacy gates)
argument-hint: "[--force]"
---

You are bootstrapping the **linum-govern** Governed Engineering OS into the current repo.
Read `${CLAUDE_PLUGIN_ROOT}/docs/LINUM-GOVERN-ARCH.md` first — it is the binding flow engine.

Perform, in order:

1. **Scan the repo** (read-only):
   - Package manager: detect lockfile (`bun.lock`, `pnpm-lock.yaml`, `package-lock.json`, `yarn.lock`).
   - Validation commands: read `package.json` scripts -> map to lint / typecheck / build / test.
   - `tsconfig` strictness, eslint/prettier config, test framework, framework (Next.js, etc.).
   - Folder structure, existing `.claude/agents`, `.claude/skills`, `AGENTS.md`, `CLAUDE.md`.
   - When detection is ambiguous, ASK the dev (AskUserQuestion) — never guess commands.

2. **Generate governance content** into `.claude/linum-govern/docs/` using the templates in
   `${CLAUDE_PLUGIN_ROOT}/templates/governance/` (hybrid):
   - Real, repo-specific `rules/` and `architecture/` derived from the scan.
   - Guided-template `contracts/` and `workflows/`.
   - `system/`, `plans/` (with `PLAN-TEMPLATE.md`).

3. **Write config + state**:
   - `.claude/linum-govern/config.json` = `{ packageManager, validationCommands, criticalFileGlobs, planDir }`.
   - `.claude/linum-govern/state/` (empty; holds approval + evidence markers).

4. **Inject managed blocks** (idempotent, delimited by
   `<!-- BEGIN linum-govern -->` / `<!-- END linum-govern -->`) into `CLAUDE.md`,
   `AGENTS.md`, and `.cursorrules`, pointing to `.claude/linum-govern/docs/` as the
   governance source of truth. Re-running updates the block in place.

5. **Migrate legacy gates**: scan `.claude/settings.local.json` and `.claude/settings.json`
   for any registration pointing at a legacy advisory `plan-gate.sh`; disable it inside a
   managed block so it does not double-fire with the plugin gates.

6. **Report**: list what was generated, the detected validation commands, the
   critical-file globs, and which gates are now active. Recommend running `/govern-doctor`.

All generated files use inline-code file references (`path/to/file`), never markdown-link
imports. Argument: `$ARGUMENTS` (use `--force` to overwrite existing governance content).
