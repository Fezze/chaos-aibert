# Concept

Chaos AIbert is a continuous AI review agent for repositories.

The project borrows the controlled-randomness idea from Chaos Monkey, but applies it to software maintenance rather than infrastructure failure testing.

Classic chaos engineering asks:

> What happens when part of the system fails?

Chaos AIbert asks:

> What happens when this part of the repository is inspected in context by a tireless reviewer?

## Problem

Repositories decay over time:

- documentation drifts from implementation,
- tests stop representing important behavior,
- abstractions become too broad,
- retries are added without idempotency,
- configuration grows without ownership,
- old assumptions remain hidden in code,
- architecture diagrams become aspirational rather than descriptive,
- CI/CD grows fragile,
- production debugging depends on tribal knowledge.

Most teams notice these problems late. Standard pull request review catches only the current change. Periodic architecture reviews are rare. Documentation reviews are often manual and skipped.

Chaos AIbert fills the gap by continuously sampling the repository and asking focused questions.

## Non-goals

Chaos AIbert is not:

- a replacement for human code review,
- a formatter,
- a generic linter,
- a vulnerability scanner,
- an auto-refactoring bot without constraints,
- a tool that should comment on every minor style preference.

It should focus on findings with evidence and operational value.

## Design principles

### 1. Controlled randomness

The target is selected with randomness, but the randomness can be weighted by risk signals.

Examples:

- recently changed files,
- files with many callers,
- files with high complexity,
- files without nearby tests,
- files touching external integrations,
- files touching database migrations,
- files repeatedly changed by different people,
- stale files in critical paths.

### 2. Context before opinion

Chaos AIbert should not review an isolated file as if it existed alone.

It should gather enough context to reason about:

- callers,
- tests,
- documentation,
- module boundaries,
- recent changes,
- configuration,
- database migrations,
- CI/CD behavior,
- runtime expectations.

### 3. Output normalization

Every finding should be converted into a stable schema before being routed.

This makes it possible to send the same finding to Markdown, JSON, Jira, GitHub, GitLab, Slack, or a future custom output adapter.

### 4. Autonomy is configurable

Some teams only want reports. Others may allow ticket creation. Some may allow documentation PRs. Full autonomy must be explicit and guarded.

### 5. High signal, low noise

Noise destroys trust. Chaos AIbert should prefer fewer, stronger findings over many weak observations.
