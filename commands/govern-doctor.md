---
description: Diagnose linum-govern setup — hook conflicts / double-fire, missing config, legacy gate registrations, and self-containment drift
argument-hint: ""
---

Run a diagnostic of the linum-govern installation in this repo. Read
`${CLAUDE_PLUGIN_ROOT}/docs/LINUM-GOVERN-ARCH.md` for the expected gate set. Report a
checklist (pass / warn / fail) covering:

1. **Initialization** — does `.claude/linum-govern/config.json` exist? Are
   `validationCommands` and `criticalFileGlobs` populated?
2. **Hook registration** — are the plugin gates (`plan-gate`, `approval-gate`,
   `delivery-gate`) active via the plugin's `hooks/hooks.json`?
3. **Double-fire** — scan `.claude/settings.local.json` and `.claude/settings.json` for any
   registration that duplicates a plugin gate (especially a legacy advisory `plan-gate.sh`).
   If found, report the exact matcher + command and how to disable it (or re-run
   `/init-linum` to auto-migrate).
4. **State sanity** — list approval + evidence markers in `.claude/linum-govern/state/`;
   flag stale or orphaned markers.
5. **Self-containment** — confirm orchestrators reference only bundled `lg-*` agents and the
   plugin hardcodes no repo commands.

End with the single most important action the dev should take, if any.
