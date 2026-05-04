# ADR 0001: Pipeline-first execution model

## Status

Proposed

## Context

Chaos AIbert needs to run repeatedly against repositories and optionally interact with repository platforms.

CI/CD pipelines already provide:

- checked-out repository state,
- commit SHA,
- branch context,
- PR/MR context,
- secrets management,
- artifact upload,
- scheduling,
- permission scoping.

## Decision

Chaos AIbert will be designed as a pipeline-first tool.

The default runtime will be a Docker container executed in GitHub Actions or GitLab CI.

## Consequences

Positive:

- easy adoption,
- no dedicated server required,
- clear permissions,
- scheduled and change-triggered runs,
- artifacts are attached to pipeline runs.

Negative:

- runtime is limited by CI job constraints,
- long-running deep reviews may need separate orchestration later,
- platform-specific adapters are required.
