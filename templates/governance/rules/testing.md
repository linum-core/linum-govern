# Rule: Testing

> Enforced by `lg-test`; runs via the test validation command.

- Test framework: {{TEST_FRAMEWORK}}. Run with `{{TEST_COMMAND}}`.
- Every new function gets a test; every bug fix gets a regression test.
- Tests are F.I.R.S.T: fast, independent, repeatable, self-validating, timely.
- Mock external I/O (API, DB, filesystem) with named fake classes, not inline stubs.
- Never claim passing without showing the run output.

{{TESTING_OVERRIDES}}
