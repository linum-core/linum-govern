---
description: linum-govern state management — status, approve a plan, grant a critical-file change, bypass a gate, or show active gates
argument-hint: "status | approve <plan> | approve-change <file> | bypass <gate> <reason> | gates"
---

Manage linum-govern state. Subcommand + args: `$ARGUMENTS`. Operate on
`.claude/linum-govern/state/` and read `.claude/linum-govern/config.json`. Read
`${CLAUDE_PLUGIN_ROOT}/docs/LINUM-GOVERN-ARCH.md` for gate semantics.

- **status** — show: initialized? active gates, latest plan + its approval state, pending
  validation evidence, recorded bypasses.
- **approve `<plan>`** — write an approved-plan marker for the given plan id (store plan id
  + content hash). This unblocks the plan gate for edits scoped to that plan.
- **approve-change `<file|glob>`** — write a per-change approval marker so the approval gate
  stops `ask`ing for that critical file in this change set.
- **bypass `<gate> <reason>`** — record an explicit, dev-authorized bypass of a gate
  (`plan` | `approval` | `delivery`) with the reason and timestamp in `state/`. Bypasses are
  always logged, never silent.
- **gates** — list the three gates (plan, approval, delivery), their current condition, and
  whether each would currently `ask` or `allow`.

Never modify generated governance docs here — this command only touches state.
