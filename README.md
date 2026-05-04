# Chaos AIbert

**Chaos AIbert** is an AI-powered review monkey for continuous repository maintenance.

Instead of randomly breaking infrastructure like a traditional Chaos Monkey, Chaos AIbert randomly selects parts of a codebase and reviews them in context. It looks for code-quality issues, reliability risks, missing tests, stale documentation, security concerns, database problems, and architectural drift before they become expensive.

The name is intentional: **AIbert**, not Albert — a small nod to AI and to the idea of a smart reviewer inspired by Albert Einstein.

> Chaos AIbert does not break your system. It questions your codebase.

## Status

This repository currently contains the product and technical design only. Implementation is intentionally deferred until the operating model is clear.

## Core idea

Chaos AIbert runs as a pipeline job in GitHub or GitLab. It selects one or more repository targets, gathers relevant context, runs one or more AI review modes, classifies the findings, and routes output to configurable destinations.

A target can be:

- a class or source file,
- a package or module,
- an endpoint,
- a database migration,
- a test file,
- a CI/CD file,
- a documentation page,
- an architectural decision record,
- a business flow inferred from related files.

The first version should behave like a reviewer, not an auto-fixer. Later versions may enable controlled autonomy, including documentation updates, issue creation, branch creation, and pull/merge request creation.

## Operating model

```text
Pipeline trigger
    -> Platform detector
    -> Repository scanner
    -> Target selector
    -> Context collector
    -> Review mode runner
    -> Finding classifier
    -> Output router
    -> Optional autonomous actions
```

Chaos AIbert is designed to run inside CI/CD:

- GitHub Actions on GitHub repositories.
- GitLab CI on GitLab repositories.
- No mixed-platform assumption. A run operates in the platform where the repository lives.

## Review modes

Chaos AIbert supports multiple review modes. A single run may execute one mode or a configured set of modes.

| Mode | Purpose |
|---|---|
| `code` | Local code quality, readability, complexity, maintainability. |
| `context` | How the selected target fits with callers, dependencies, contracts, and module boundaries. |
| `reliability` | Retry, timeout, idempotency, failure modes, observability, production risk. |
| `tests` | Missing tests, weak tests, brittle tests, untested edge cases. |
| `docs` | Drift between implementation and documentation. |
| `architecture` | Architectural drift, dependency direction, layering, ownership boundaries. |
| `security` | Input validation, secrets, auth/authz assumptions, unsafe defaults. |
| `database` | Transactions, migrations, indexes, query shape, locking, consistency. |
| `ci` | Pipeline quality, missing gates, fragile build/test steps, release-risk signals. |
| `full` | Runs all enabled review modes for the selected target. |

## Output types

Findings are normalized before being routed.

| Output type | Meaning |
|---|---|
| `NO_ACTION` | No meaningful issue found. |
| `REVIEW_NOTE` | Useful observation, not worth a ticket. |
| `CREATE_TICKET` | Concrete issue that should enter the backlog. |
| `CREATE_PR` | Concrete change can be proposed as a pull/merge request. |
| `UPDATE_DOCS` | Documentation is stale or missing. |
| `ADD_TESTS` | Tests are missing or weak. |
| `ARCHITECTURE_REVIEW_REQUIRED` | Finding suggests a broader design problem. |
| `SECURITY_REVIEW_REQUIRED` | Finding should be reviewed by a security-aware human. |

## Integrations

Chaos AIbert separates platform integrations from output integrations.

### Repository platforms

- GitHub adapter.
- GitLab adapter.

The platform adapter handles repository metadata, pipeline context, comments, branches, commits, pull requests, and merge requests.

### Ticket systems

Initial ticket integration target:

- Jira.

The output system is modular. Jira should be only the first ticket adapter, not a hard dependency.

Planned output adapters:

- Markdown report.
- GitHub issue.
- GitLab issue.
- Jira ticket.
- Pull request / merge request comment.
- Artifact uploaded to pipeline run.
- Slack / Teams notification.
- Local JSON output for custom automation.

## Autonomy levels

Chaos AIbert supports configurable autonomy.

| Level | Name | Behavior |
|---|---|---|
| `0` | Report only | Writes a Markdown/JSON report. No external mutations. |
| `1` | Comment only | Adds pipeline/PR/MR comments. No tickets or code changes. |
| `2` | Ticket creation | Creates Jira/GitHub/GitLab tickets for high-confidence findings. |
| `3` | Docs branch | Creates documentation update branches/PRs only. |
| `4` | Suggested fix branch | Creates branches/PRs/MRs with proposed fixes, but never merges. |
| `5` | Full autonomous maintenance | Can create tickets, update docs, open PRs/MRs, and chain follow-up reviews under strict policy gates. |

Autonomy level `5` must be explicitly enabled and should require strong guardrails.

## Guardrails

Chaos AIbert should not become a spam generator.

A finding can create a ticket only if it contains:

- concrete file/path evidence,
- specific behavior or risk,
- severity,
- confidence,
- suggested remediation,
- suggested verification or tests,
- clear reason why it is not only stylistic preference.

A fully autonomous action must satisfy:

- configured autonomy level allows it,
- confidence threshold is met,
- output policy allows the destination,
- mutation target is inside allowed paths,
- branch naming policy is followed,
- no protected files are modified unless explicitly allowed.

## Recommended MVP

The initial implementation should be deliberately conservative:

1. Run as Docker container in GitHub Actions or GitLab CI.
2. Select one random source file using weighted randomness.
3. Gather nearby context: tests, imports, docs, recent changes, package/module metadata.
4. Run `code`, `tests`, `docs`, and `reliability` modes.
5. Emit Markdown and JSON reports as pipeline artifacts.
6. Do not create tickets or PRs by default.

## Example usage

### GitHub Actions

```yaml
name: Chaos AIbert

on:
  schedule:
    - cron: "17 8 * * 1-5"
  workflow_dispatch:

jobs:
  review:
    runs-on: ubuntu-latest
    permissions:
      contents: read
      issues: write
      pull-requests: write
    steps:
      - uses: actions/checkout@v4
      - name: Run Chaos AIbert
        uses: docker://ghcr.io/fezze/chaos-aibert:latest
        env:
          CHAOS_AIBERT_PLATFORM: github
          CHAOS_AIBERT_MODES: code,tests,docs,reliability
          CHAOS_AIBERT_AUTONOMY_LEVEL: "0"
          CHAOS_AIBERT_OUTPUTS: markdown,json
```

### GitLab CI

```yaml
chaos_aibert:
  image: ghcr.io/fezze/chaos-aibert:latest
  stage: test
  variables:
    CHAOS_AIBERT_PLATFORM: gitlab
    CHAOS_AIBERT_MODES: code,tests,docs,reliability
    CHAOS_AIBERT_AUTONOMY_LEVEL: "0"
    CHAOS_AIBERT_OUTPUTS: markdown,json
  script:
    - chaos-aibert run
  artifacts:
    when: always
    paths:
      - chaos-aibert-output/
```

## Documentation

- [Concept](docs/concept.md)
- [Architecture](docs/architecture.md)
- [Review modes](docs/review-modes.md)
- [Target selection](docs/target-selection.md)
- [Context collection](docs/context-collection.md)
- [Output model](docs/output-model.md)
- [Autonomy model](docs/autonomy-model.md)
- [Platform integrations](docs/platform-integrations.md)
- [Jira integration](docs/jira-integration.md)
- [Pipeline examples](docs/pipeline-examples.md)
- [Docker runtime](docs/docker-runtime.md)
- [Security and guardrails](docs/security-and-guardrails.md)
- [Roadmap](docs/roadmap.md)

## License

MIT, unless changed before implementation starts.
