# ADR 0002: Modular output adapters

## Status

Proposed

## Context

Chaos AIbert may need to write findings to many destinations:

- Markdown reports,
- JSON artifacts,
- Jira tickets,
- GitHub issues,
- GitLab issues,
- PR/MR comments,
- future notification tools.

Hard-coding Jira or a single platform into the review engine would make the design brittle.

## Decision

The review engine will produce normalized findings. Output destinations will be implemented as adapters.

Jira will be the first ticket-system adapter but not a core dependency.

## Consequences

Positive:

- easier to add new outputs,
- easier to test,
- easier to run report-only mode,
- platform and ticket systems remain separate.

Negative:

- requires a stable internal finding schema,
- adapter configuration must be carefully designed.
