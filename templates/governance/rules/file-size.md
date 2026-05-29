# Rule: File & Function Size

> Enforced by `lg-code-reviewer` and `governance-auditor`.

- Functions: {{FUNCTION_SIZE}} (default 4-20 lines). Split if longer.
- Files: under {{FILE_SIZE}} lines (default 500). Split by responsibility.
- Prefer small focused modules over god files. When a file grows large, it is doing too
  much — extract.
