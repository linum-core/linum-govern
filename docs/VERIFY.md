# Verification Runbook

End-to-end checks for linum-govern. Run after installing the plugin into a target repo.

## 0. Install
```bash
claude plugin marketplace add <path-or-github-url>
claude plugin install linum-govern
```
Confirm the commands (`/init-linum`, `/plan`, `/build`, `/govern`, `/validate`,
`/govern-doctor`) and agents (`plan-orchestrator`, `tasks-orchestrator`,
`docs-standard-validator`, `governance-auditor`, `lg-*`) appear. They must work even with the
host repo's `.claude/agents/` empty (self-containment).

## 1. Initialize
```
/init-linum
```
Expect `.claude/linum-govern/docs/{system,architecture,rules,contracts,workflows,plans}` +
`config.json` + `state/`, and managed blocks injected into `CLAUDE.md`, `AGENTS.md`,
`.cursorrules`. No `{{TOKEN}}` placeholders should remain.

## 2. Ask-gate proof (plan gate)
Attempt an `Edit` to a normal source file with no approved plan -> the plan gate returns
`ask` describing the missing approval. (Edits under `.claude/linum-govern/` are exempt.)

## 3. No double-fire
If a legacy advisory `plan-gate.sh` was registered, run `/govern-doctor` -> it reports the
conflict; after `/init-linum` migration the gate fires once per event (one sentinel in
`state/.sentinels`).

## 4. Plan -> approve -> edit
```
/plan "add a small UI tweak"      # produces docs/plans/PLAN-NNN; asks on uncertainty
/govern approve PLAN-NNN          # writes approved-plan marker
```
Edits within the plan now proceed without the plan-gate ask.

## 5. Build + validate
```
/build
```
Subtasks dispatch to `lg-*` specialists in subagents; `/validate` runs only the commands in
`config.json` and records a `validation-evidence` marker.

## 6. Delivery gate
`git commit` before evidence -> delivery gate `ask`s; after `/validate` passes -> allowed.

## 7. Bilingual + style
All plugin/`.claude/**` docs in English; chat in Portuguese; file references inline-code, no
markdown-link imports.
