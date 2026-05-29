---
description: Plan Orchestrator — deep discovery, scope/goals/non-goals, architecture validation, then produce an approvable governed plan
argument-hint: "<what you want to build or change>"
---

Invoke the **Plan Orchestrator** for this request: `$ARGUMENTS`

Delegate to the `plan-orchestrator` agent. It MUST follow the planning half of the flow
engine at `${CLAUDE_PLUGIN_ROOT}/docs/LINUM-GOVERN-ARCH.md`:

1. **Context loading** — read `.claude/linum-govern/docs/{system,architecture,rules,workflows,contracts}`.
   If `.claude/linum-govern/config.json` is missing, stop and tell the dev to run `/init-linum`.
2. **Grill-With-Docs** deep discovery — map skills/agents/rules; define scope, Goals,
   Non-Goals, critical files; map execution flow + validation plan; map code patterns;
   dispatch `lg-*` specialists in subagents for crucial points (architecture, seo, security,
   API integration) to protect the context window.
3. **Architecture validation** — on violation, STOP, explain, propose alternatives.
4. **Every uncertainty -> AskUserQuestion** to the dev before finalizing.
5. **Output** `.claude/linum-govern/docs/plans/PLAN-NNN-<topic>.md` (`status: draft`) from
   the plan template.
6. State that the plan is ready for review / adjustment / approval via `/govern approve`.

Do NOT begin implementation. Planning only. The plan gate keeps edits `ask`-gated until the
plan is approved.
