---
description: Run linum-govern validations on demand — deterministic commands plus optional crucial agent validation — and record evidence
argument-hint: "[deterministic | crucial | all] (default all)"
---

Run validations and record evidence. Mode: `$ARGUMENTS` (default `all`). Follow the
validation contract in `${CLAUDE_PLUGIN_ROOT}/docs/LINUM-GOVERN-ARCH.md` (stages 2.8 / 2.9).

1. **deterministic** — read `.claude/linum-govern/config.json.validationCommands` and run
   exactly those (e.g. lint, typecheck, build, test). If config is missing, stop and tell
   the dev to run `/init-linum`. Capture exit codes + key output. Do NOT invent commands.
2. **crucial** — dispatch the relevant bundled `lg-*` agents for domain validation
   (architecture, seo, a11y, tests, security) based on what changed.
3. **Record** a validation-evidence marker in `.claude/linum-govern/state/` keyed to the
   active plan, summarizing pass/fail per check. The delivery gate reads this marker.
4. **Report** a concise pass/fail table. Never claim success without showing the evidence.
