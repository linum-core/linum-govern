# Rule: Security

> Enforced by `lg-security`; sensitive changes route through the approval gate.

- No hardcoded secrets/credentials. Use the repo's secret mechanism: {{SECRET_MECHANISM}}.
- Validate and sanitize input at system boundaries. Guard against OWASP Top 10
  (injection, XSS, SQLi, broken authz, etc.).
- Auth / session handling changes are critical files and require approval.
- Keep dependencies current; flag known-risky packages.
- Defensive posture only — no offensive tooling generated here.

{{SECURITY_OVERRIDES}}
