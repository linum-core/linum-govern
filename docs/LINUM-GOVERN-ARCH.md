# LINUM-GOVERN — Flow Engine

> This document is the **engine** and the **binding contract** for the linum-govern
> pipeline. It is not narrative documentation — it is the spec the system executes against.
> Every orchestrator (`plan-orchestrator`, `tasks-orchestrator`) and every governance skill
> MUST read this file and conform to it. Deviating from this flow triggers a
> `governance-auditor` flag.

## 1. Pipeline (full flow)

```mermaid
flowchart TD
    PROMPT([Prompt / request]) --> PO["Plan Orchestrator<br/>(/plan)"]

    %% ---------- PLANNING PHASE ----------
    PO --> CTX["Context Loading<br/>read .claude/linum-govern/docs/{system,architecture,rules,workflows,contracts}"]
    CTX --> GRILL["Grill-With-Docs<br/>(deep discovery)"]

    subgraph DISCOVERY["Grill-With-Docs — deep discovery"]
        direction TB
        G1["Map skills / agents / rules"]
        G2["Define scope<br/>(what to read, backlog, docs to create, sub-plan subdivisions)"]
        G3["Define Goals / Non-Goals<br/>+ critical files needing approval"]
        G4["Map execution flow<br/>(with dev validation)"]
        G5["Define how to validate<br/>(browser, devtools, lint, tsc, build, other)"]
        G6["Map code patterns + best practices"]
        G7["Crucial points -> dispatch specialist agents<br/>(lg-seo, lg-architect, lg-security, API integration)<br/>IN SUBAGENTS to protect context"]
        G1 --> G2 --> G3 --> G4 --> G5 --> G6 --> G7
    end

    GRILL --> DISCOVERY
    DISCOVERY --> ARCHVAL["Architecture Validation<br/>boundaries, coupling, SoC, scalability,<br/>security, observability, performance"]

    ARCHVAL -->|violation| VIOL["STOP -> explain violation -> propose alternatives"]
    VIOL --> ASKDEV1{{"Ask dev to validate behavior<br/>(AskUserQuestion)"}}
    ARCHVAL -->|uncertainty| ASKDEV1
    ASKDEV1 --> PLANDOC["Write PLAN-NNN-topic.md<br/>(status: draft) in docs/plans/"]
    ARCHVAL -->|clean| PLANDOC

    PLANDOC --> GATE_PLAN{{"PLAN GATE (ask)<br/>approved-plan marker present?"}}
    GATE_PLAN -->|no| ASK_APPROVE{{"Ask dev: review / adjust / approve"}}
    ASK_APPROVE -->|/govern approve| APPROVED["Approved plan<br/>(marker written to state/)"]
    GATE_PLAN -->|yes| APPROVED

    %% ---------- EXECUTION PHASE ----------
    APPROVED --> TO["Tasks Orchestrator builder<br/>(/build)"]
    TO --> DECOMP["Decompose into deterministic subtasks<br/>+ dependency graph + safe parallelism (waves)<br/>+ validation order + review checkpoints"]
    DECOMP --> ASSIGN["Assign each subtask to a bundled lg-* specialist<br/>(each in its OWN subagent context)"]

    subgraph EXEC["Execution specialists (subdivided context)"]
        direction LR
        E1["lg-architect"]
        E2["lg-frontend"]
        E3["lg-react-perf"]
        E4["lg-seo"]
        E5["lg-3d"]
        E6["lg-test"]
        E7["lg-code-reviewer"]
        E8["lg-security"]
    end

    ASSIGN --> EXEC
    EXEC --> RETURN1["Return implementations to orchestrator"]

    RETURN1 --> DETVAL["Deterministic Validation<br/>(commands from config.json:<br/>lint / typecheck / build / test)"]
    DETVAL -->|fail| LOOP["Make changes<br/>(loop; escalate to NEW plan if scope breaks)"]
    LOOP --> DECOMP
    DETVAL -->|pass| CRUCVAL["Crucial Validation<br/>(specific lg-* agents per implementation:<br/>architecture, seo, a11y, tests, security)"]
    CRUCVAL -->|issues| LOOP
    CRUCVAL -->|pass| DEVVAL{{"Dev validation<br/>(AskUserQuestion: confirm behavior)"}}

    %% ---------- DOCS GOVERNANCE ----------
    DEVVAL --> DOCS["Docs Governance<br/>(docs-standard-validator)<br/>create/update skills, rules, README, contracts"]
    DOCS --> DOCSVAL["Validate vs local docs standard"]
    DOCSVAL --> DEVVAL2{{"Dev validates docs"}}

    %% ---------- DELIVERY ----------
    DEVVAL2 --> GATE_DELIVERY{{"DELIVERY GATE (ask)<br/>validation evidence + architecture + docs complete?"}}
    GATE_DELIVERY -->|incomplete| ASKDEV3{{"Ask dev to validate + confirm delivery"}}
    ASKDEV3 --> DELIVER([Delivery])
    GATE_DELIVERY -->|complete| DELIVER
```

## 2. Stage contracts

Each stage declares: **owner**, **entry criteria**, **exit criteria**, **gate** guarding the
transition out of it, and the **validation** it must satisfy.

### 2.1 Context Loading
- **Owner:** `plan-orchestrator` (via `governed-planning` skill).
- **Entry:** a `/plan` request exists; repo has been initialized with `/init-linum`.
- **Exit:** governance source of truth under `.claude/linum-govern/docs/` is loaded into
  context (`system`, `architecture`, `rules`, `workflows`, `contracts`).
- **Gate:** none (read-only).
- **Validation:** if `.claude/linum-govern/config.json` is missing -> stop and instruct
  `/init-linum` first.

### 2.2 Grill-With-Docs (deep discovery)
- **Owner:** `plan-orchestrator` (via `grill-with-docs` skill).
- **Entry:** context loaded.
- **Exit:** scope, goals, non-goals, critical files, execution-flow map, validation plan,
  code-pattern map, and specialist findings are all captured.
- **Gate:** none, but every uncertainty MUST become an AskUserQuestion before leaving this
  stage.
- **Validation:** crucial-point investigations run in **subagents** (`lg-*`), never inline,
  to protect the context window.

### 2.3 Architecture Validation
- **Owner:** `governance-auditor` + `architecture-validation` skill.
- **Entry:** discovery complete.
- **Exit:** boundaries / coupling / SoC / scalability / maintainability / security /
  observability / performance assessed.
- **Gate:** on violation -> STOP, explain, propose alternatives, AskUserQuestion.
- **Validation:** documented architecture-impact assessment attached to the plan.

### 2.4 Plan Document
- **Owner:** `plan-orchestrator`.
- **Entry:** architecture validated (or alternatives chosen with the dev).
- **Exit:** `docs/plans/PLAN-NNN-<topic>.md` written with `status: draft` using
  `templates/governance/plans/PLAN-TEMPLATE.md`.
- **Gate:** **PLAN GATE** — `plan-gate.sh` returns `ask` for any Edit/Write while no
  approved-plan marker exists.
- **Validation:** plan contains goals, non-goals, scope, risks, dependencies, architecture
  impact, validation plan, rollback notes, critical files.

### 2.5 Approval
- **Owner:** dev (human).
- **Entry:** plan in `draft`.
- **Exit:** `/govern approve <plan>` writes an approved-plan marker to `state/`.
- **Gate:** edits remain `ask`-gated until the marker exists.
- **Validation:** marker references the exact plan id + a content hash.

### 2.6 Tasks Orchestration
- **Owner:** `tasks-orchestrator` (via `governed-execution` skill).
- **Entry:** approved plan.
- **Exit:** subtasks with dependency graph, parallelism waves, validation order, review
  checkpoints, and per-subtask agent assignment + required validation.
- **Gate:** none (planning of execution).
- **Validation:** every subtask names the `lg-*` agent that owns it and the validation it
  must run.

### 2.7 Execution (specialists, subdivided context)
- **Owner:** bundled `lg-*` agents.
- **Entry:** assigned subtask.
- **Exit:** implementation returned to the orchestrator.
- **Gate:** **APPROVAL GATE** — `approval-gate.sh` returns `ask` when a critical-file glob
  is touched without a per-change approval marker.
- **Validation:** implementation follows repo patterns + contracts from
  `.claude/linum-govern/docs/`.

### 2.8 Deterministic Validation
- **Owner:** `deterministic-validation` skill.
- **Entry:** implementation returned.
- **Exit:** all configured commands run and analyzed; evidence recorded in `state/`.
- **Gate:** failures loop back to execution (or escalate to a new plan if scope broke).
- **Validation:** commands come exclusively from `config.json.validationCommands`.

### 2.9 Crucial Validation
- **Owner:** specific `lg-*` agents matched to the implementation.
- **Entry:** deterministic validation passed.
- **Exit:** domain validations (architecture, seo, a11y, tests, security) passed.
- **Gate:** issues loop back to execution.
- **Validation:** each crucial validation records pass/fail + evidence.

### 2.10 Dev Validation
- **Owner:** dev (human), prompted by the orchestrator.
- **Entry:** crucial validation passed.
- **Exit:** dev confirms behavior (AskUserQuestion).

### 2.11 Docs Governance
- **Owner:** `docs-standard-validator` (via `docs-governance` skill).
- **Entry:** dev validated implementation.
- **Exit:** new/updated skills, rules, README, contracts written and validated against the
  local docs standard; dev validates docs.
- **Gate:** none, but delivery gate checks docs completeness.

### 2.12 Delivery
- **Owner:** dev + orchestrator.
- **Entry:** docs validated.
- **Exit:** delivery (commit / PR).
- **Gate:** **DELIVERY GATE** — `delivery-gate.sh` returns `ask` on `git commit` /
  `gh pr create` unless a validation-evidence marker for the current plan exists.
- **Validation:** evidence + architecture respected + docs updated.

## 3. Gate summary

| Gate | Hook | Trigger | Decision when unmet |
|------|------|---------|---------------------|
| Plan gate | `plan-gate.sh` | Edit / Write / MultiEdit | `ask` — no approved plan for this change |
| Approval gate | `approval-gate.sh` | Edit / Write on `criticalFileGlobs` | `ask` — critical file without per-change approval |
| Delivery gate | `delivery-gate.sh` | Bash `git commit` / `gh pr create` | `ask` — missing validation evidence |

All gates default to `allow` when their condition is satisfied. None hard-fails: each emits
`hookSpecificOutput.permissionDecision: "ask"` with a descriptive
`permissionDecisionReason`. Bypass is explicit (`/govern bypass`) and recorded in `state/`.

## 4. Self-containment invariants

1. Orchestrators dispatch ONLY to bundled `lg-*` agents — never to host-repo agents.
2. No command, path, or glob is hardcoded in the plugin — all read from
   `.claude/linum-govern/config.json`.
3. Generated governance content lives ONLY under `.claude/linum-govern/docs/` in the target
   repo.
4. File references in all generated files use inline code (`path/to/file`), never
   markdown-link imports.
