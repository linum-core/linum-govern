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
   `${CLAUDE_PLUGIN_ROOT}/templates/governance/` (hybrid). Copy each template and replace
   every `{{TOKEN}}` placeholder with the real value derived from the scan
   (`{{REPO_NAME}}`, `{{PACKAGE_MANAGER}}`, `{{VALIDATION_COMMANDS}}`, `{{STACK_SUMMARY}}`,
   `{{FOLDER_MAP}}`, `{{CRITICAL_FILE_GLOBS}}`, etc.). Leave no placeholder behind.
   - Real, repo-specific `rules/` and `architecture/` derived from the scan.
   - Guided-template `contracts/` and `workflows/` (fill what is known; mark the rest for
     dev refinement).
   - `system/`, `plans/` (with `PLAN-TEMPLATE.md`).

3. **Write config + state**:
   - `.claude/linum-govern/config.json` — shape per
     `${CLAUDE_PLUGIN_ROOT}/templates/governance/config.example.json`:
     `{ packageManager, planDir, validationCommands, criticalFileGlobs }`.
   - `.claude/linum-govern/state/` (empty; holds approval + evidence markers).

4. **Inject managed blocks** from `${CLAUDE_PLUGIN_ROOT}/templates/inject/` (idempotent,
   delimited by `<!-- BEGIN linum-govern -->` / `<!-- END linum-govern -->`, or `#`-style
   for `.cursorrules`) into `CLAUDE.md` (`CLAUDE.md.block`), `AGENTS.md` (`AGENTS.md.block`),
   and `.cursorrules` (`cursorrules.block`). Create the file if absent; replace the block in
   place if present. Never duplicate the block.

5. **Migrate legacy gates**: scan `.claude/settings.local.json` and `.claude/settings.json`
   for any registration pointing at a legacy advisory `plan-gate.sh`; disable it inside a
   managed block so it does not double-fire with the plugin gates.

6. **Report**: list what was generated, the detected validation commands, the
   critical-file globs, and which gates are now active. Recommend running `/govern-doctor`.

All generated files use inline-code file references (`path/to/file`), never markdown-link
imports. Argument: `$ARGUMENTS` (use `--force` to overwrite existing governance content).
