# Contract: Approval Gates

> Guided template. Defines what requires a dev confirmation. Gates are ask-gates: they
> describe the block and route a dev decision; they never hard-fail.

## Gates
| Gate | When | Unmet decision |
|------|------|----------------|
| Plan | Edit/Write/MultiEdit without an approved plan | `ask` |
| Approval | Edit/Write on a critical file | `ask` |
| Delivery | `git commit` / `gh pr create` without validation evidence | `ask` |

## Critical files (require approval)
{{CRITICAL_FILE_GLOBS}}

Typical: auth/session, contracts, architecture-defining modules, public API, infra/CI.

## Bypass
Explicit and recorded: `/govern bypass <gate> <reason>`. Never silent.

## Exemptions
Edits under `.claude/linum-govern/` (governance bookkeeping) are always allowed.

{{APPROVAL_OVERRIDES}}
