# Review modes

Chaos AIbert supports multiple review modes. Modes can run independently or together.

## `code`

Local source-code review.

Checks:

- readability,
- naming,
- complexity,
- method and class responsibility,
- duplication,
- dead branches,
- exception handling,
- hidden side effects,
- overly broad abstractions,
- unclear invariants.

Expected output:

- maintainability findings,
- refactoring suggestions,
- readability notes only when they affect understanding or risk.

## `context`

Contextual review of the selected target inside the repository.

Checks:

- callers and callees,
- module boundaries,
- contracts,
- duplicated logic in nearby modules,
- dependency direction,
- whether the target violates local conventions,
- whether implementation matches surrounding architecture.

Expected output:

- cross-file findings,
- module boundary issues,
- integration contract concerns.

## `reliability`

Production-risk review.

Checks:

- retry safety,
- idempotency,
- timeout handling,
- fallback behavior,
- transactional boundaries,
- duplicate message handling,
- error logging,
- metrics,
- alertability,
- degraded-mode behavior,
- partial failure behavior.

Expected output:

- operational risks,
- missing observability,
- failure-mode findings,
- suggested tests for failure paths.

## `tests`

Test coverage and test-quality review.

Checks:

- missing tests,
- weak assertions,
- tests coupled to implementation details,
- excessive mocking,
- missing edge cases,
- missing contract tests,
- missing negative-path tests,
- tests that do not represent business behavior.

Expected output:

- concrete suggested tests,
- cases where existing tests give false confidence.

## `docs`

Documentation drift review.

Checks:

- README accuracy,
- ADR consistency,
- API documentation accuracy,
- configuration documentation,
- examples matching current code,
- diagrams matching module structure,
- changelog/release notes requirements.

Expected output:

- stale documentation findings,
- proposed documentation updates,
- missing documentation notes.

## `architecture`

Architectural drift review.

Checks:

- layering violations,
- dependency cycles,
- unclear ownership,
- misplaced responsibilities,
- accidental coupling,
- domain leakage,
- infrastructure leaking into business logic,
- inconsistent patterns across modules.

Expected output:

- architecture findings,
- ADR suggestions,
- requests for broader review when the issue exceeds one file.

## `security`

Security-oriented review.

Checks:

- unvalidated input,
- unsafe deserialization,
- secret handling,
- token handling,
- authorization assumptions,
- authentication assumptions,
- injection risks,
- insecure defaults,
- logging of sensitive data.

Expected output:

- high-confidence security concerns,
- recommended human security review for uncertain but plausible issues.

## `database`

Database review.

Checks:

- transaction scope,
- isolation assumptions,
- locking behavior,
- missing indexes,
- migration reversibility,
- destructive migrations,
- query shape,
- N+1 risks,
- batch behavior,
- consistency with application retry logic.

Expected output:

- database-risk findings,
- migration review notes,
- suggested indexes or transactional tests when evidence supports them.

## `ci`

Pipeline review.

Checks:

- missing test gates,
- fragile caching,
- unpinned action versions,
- secrets exposure,
- release steps without validation,
- platform-specific assumptions,
- missing artifact retention,
- unclear failure behavior.

Expected output:

- CI/CD risk notes,
- build hardening suggestions,
- release safety findings.

## `full`

Runs all enabled modes.

This mode should be used carefully because it consumes more model context and can produce too much output. The finding classifier must aggressively deduplicate and suppress weak findings.
