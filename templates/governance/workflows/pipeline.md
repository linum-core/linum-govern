# Workflow: Pipeline

> The end-to-end governed pipeline for `{{REPO_NAME}}`. Authoritative diagram + stage
> contracts live in the plugin flow engine `docs/LINUM-GOVERN-ARCH.md`.

```
PROMPT -> /plan (Plan Orchestrator) -> Grill-With-Docs -> Architecture Validation
       -> PLAN (draft) -> dev review -> /govern approve
       -> /build (Tasks Orchestrator) -> waves of lg-* specialists
       -> Deterministic Validation -> Crucial Validation -> Dev Validation
       -> Docs Governance -> Delivery (gate)
```

Gates (all ask): plan, approval, delivery. See `contracts/approval-gates.md`.
