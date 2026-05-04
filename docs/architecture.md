# Architecture

Chaos AIbert is structured as a pipeline-first tool with modular adapters.

```text
+--------------------+
| CI/CD Pipeline     |
+---------+----------+
          |
          v
+--------------------+
| Runtime Entrypoint |
+---------+----------+
          |
          v
+--------------------+       +---------------------+
| Platform Adapter   |<----->| GitHub / GitLab     |
+---------+----------+       +---------------------+
          |
          v
+--------------------+
| Repository Scanner |
+---------+----------+
          |
          v
+--------------------+
| Target Selector    |
+---------+----------+
          |
          v
+--------------------+
| Context Collector  |
+---------+----------+
          |
          v
+--------------------+
| Review Runner      |
+---------+----------+
          |
          v
+--------------------+
| Finding Classifier |
+---------+----------+
          |
          v
+--------------------+       +---------------------+
| Output Router      |------>| Markdown / JSON     |
|                    |------>| Jira                |
|                    |------>| GitHub / GitLab     |
|                    |------>| PR/MR comments      |
+--------------------+       +---------------------+
```

## Components

### Runtime Entrypoint

The CLI entrypoint used inside Docker.

Example:

```bash
chaos-aibert run
```

Responsibilities:

- read configuration,
- detect CI platform if not explicitly configured,
- initialize platform adapter,
- start review run,
- write final output.

### Platform Adapter

Abstracts GitHub and GitLab differences.

Responsibilities:

- read repository metadata,
- identify current branch, commit, PR, or MR,
- discover changed files when run in change-triggered mode,
- create comments,
- create branches,
- create commits,
- open pull requests or merge requests,
- optionally create platform-native issues.

There should be no mixed-platform behavior in one run.

If the platform is GitHub, use GitHub APIs and GitHub CI context.
If the platform is GitLab, use GitLab APIs and GitLab CI context.

### Repository Scanner

Builds an index of useful repository facts.

Examples:

- source files,
- test files,
- documentation files,
- package/module boundaries,
- dependency manifests,
- database migrations,
- CI/CD files,
- infrastructure files,
- ownership files,
- ADRs,
- README files.

### Target Selector

Chooses the target of the review.

The selector can use pure randomness or weighted randomness.

Selection modes:

- `random-file`,
- `random-class`,
- `changed-file`,
- `changed-module`,
- `risk-weighted`,
- `critical-path`,
- `docs-drift`,
- `manual-target`.

### Context Collector

Collects context around the selected target.

Context can include:

- selected file content,
- related tests,
- imports and dependencies,
- callers and callees where possible,
- nearby README files,
- ADRs,
- API contracts,
- database migrations,
- configuration,
- recent git history,
- CI/CD definition,
- ownership metadata.

### Review Runner

Runs one or more review modes against the target and context.

Each mode should produce findings using a common internal format.

### Finding Classifier

Normalizes raw AI output.

Responsibilities:

- assign type,
- assign severity,
- assign confidence,
- remove weak findings,
- merge duplicates,
- detect unsupported claims,
- classify actionability.

### Output Router

Routes findings to configured destinations.

Destinations:

- Markdown report,
- JSON report,
- Jira,
- GitHub issue,
- GitLab issue,
- PR/MR comment,
- autonomous branch/PR/MR,
- notification adapter.

## Suggested internal package layout

```text
src/
  cli/
  config/
  platform/
    github/
    gitlab/
  repository/
  selection/
  context/
  review/
    modes/
  findings/
  output/
    markdown/
    json/
    jira/
    github/
    gitlab/
  autonomy/
  security/
```

Implementation language is intentionally undecided at this documentation stage.
