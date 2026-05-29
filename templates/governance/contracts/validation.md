# Contract: Validation

> Guided template. Defines what "validated" means before delivery. Refine per repo.

## Deterministic (commands — from `config.json`)
{{VALIDATION_COMMANDS}}

Each must exit 0; output is analyzed, not assumed. Evidence recorded in `state/`.

## Crucial (agent checks)
- Architecture -> `lg-architect` / `governance-auditor`.
- Frontend behavior / perf -> `lg-frontend` / `lg-react-perf`.
- SEO -> `lg-seo`. 3D/canvas -> `lg-3d`.
- Tests -> `lg-test`. Code quality -> `lg-code-reviewer`. Security -> `lg-security`.

## Evidence
A `validation-evidence` marker keyed to the active plan lists each check's pass/fail. The
delivery gate reads it. No success claim without evidence.

{{VALIDATION_OVERRIDES}}
