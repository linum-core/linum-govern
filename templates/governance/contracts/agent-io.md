# Contract: Agent I/O

> Guided template. Defines what each agent receives and must return so the orchestrators can
> compose them deterministically. Refine per repo.

## Orchestrator -> specialist (input)
- The assigned subtask (single, scoped).
- Relevant context: affected files, applicable rules from `rules/`, applicable
  architecture from `architecture/`.
- The validation the specialist must run.

## Specialist -> orchestrator (output)
- Summary of the change (files touched, intent).
- Findings with `file:line` references (inline code, never markdown-link imports).
- Validation result (pass/fail + evidence) for the required check.
- Any boundary/contract/public-API impact that needs approval.

## Rules
- Orchestrators dispatch ONLY to bundled `lg-*` agents.
- Each specialist runs in its own subagent context.

{{AGENT_IO_OVERRIDES}}
