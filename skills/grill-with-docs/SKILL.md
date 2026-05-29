---
name: grill-with-docs
description: Deep discovery for the linum-govern pipeline — maps skills/agents/rules, defines scope/goals/non-goals/critical files, plans validation, and dispatches lg-* specialists in subagents for crucial points. Use during planning before architecture validation.
---

# Grill-With-Docs (deep discovery)

The discovery node of the flow engine `docs/LINUM-GOVERN-ARCH.md`. Goal: leave no critical
unknown before architecture validation.

## Produce

1. **Capability map** — which existing skills / agents / rules are relevant.
2. **Scope** — what to read, the backlog, docs that must be created, and whether the work
   should be subdivided into multiple plans.
3. **Goals / Non-Goals** — explicit, plus the list of **critical files** that will need
   approval.
4. **Execution-flow map** — the intended order of work and where dev validation happens.
5. **Validation plan** — how the result will be checked: browser, devtools, lint,
   typecheck, build, and any domain checks. Pull command names from
   `.claude/linum-govern/config.json`.
6. **Code-pattern map** — existing patterns + best practices to follow.
7. **Crucial-point investigation** — for each high-risk area (architecture, SEO, security,
   API integration, performance), dispatch the matching `lg-*` agent **as a subagent** to
   investigate and report back. This protects the main context window.

## Rules
- Anything uncertain -> AskUserQuestion. Do not guess.
- Subagents only; never inline large investigations.
- Dispatch only to bundled `lg-*` agents.
