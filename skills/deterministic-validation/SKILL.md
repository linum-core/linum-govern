---
name: deterministic-validation
description: Run the repo's configured validation commands (lint, typecheck, build, test) and analyze results, recording evidence. Use after implementation and before delivery. Never invents commands — reads them from config.json.
---

# Deterministic Validation

Implements stage 2.8 of the flow engine `docs/LINUM-GOVERN-ARCH.md`.

## Procedure
1. Read `.claude/linum-govern/config.json`. If absent, stop and instruct `/init-linum`.
2. Run **only** the commands in `config.json.validationCommands` (typical keys: `lint`,
   `typecheck`, `build`, `test`). Never invent or substitute commands.
3. Capture exit codes + the salient output for each.
4. On any failure: analyze the cause, report it, and loop back to execution. Do not mask
   failures or claim success.
5. On full pass: write a `validation-evidence` marker to `.claude/linum-govern/state/` keyed
   to the active plan, summarizing each check's pass/fail. The delivery gate reads it.
6. Report a concise pass/fail table with evidence. Never assert success without evidence.

## Notes
- Commands are repo-specific and portable — they live only in `config.json`, never in the
  plugin.
- For large command output, summarize; keep raw logs out of the main context.
