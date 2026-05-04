# Platform integrations

Chaos AIbert supports GitHub and GitLab as repository platforms.

A single run assumes one platform only. It should not combine GitHub repository state with GitLab merge requests or the reverse.

## Platform detection

Explicit configuration is preferred:

```yaml
platform: github
```

or:

```yaml
platform: gitlab
```

Automatic detection may use CI environment variables.

### GitHub indicators

- `GITHUB_ACTIONS=true`
- `GITHUB_REPOSITORY`
- `GITHUB_SHA`
- `GITHUB_REF`
- `GITHUB_EVENT_NAME`

### GitLab indicators

- `GITLAB_CI=true`
- `CI_PROJECT_PATH`
- `CI_COMMIT_SHA`
- `CI_COMMIT_REF_NAME`
- `CI_PIPELINE_SOURCE`

## GitHub adapter

Responsibilities:

- read repository metadata,
- read PR context,
- comment on PRs,
- create issues if enabled,
- create branches if enabled,
- commit generated docs/fixes if enabled,
- open pull requests if enabled.

Required permissions depend on autonomy level.

### Minimal report-only GitHub permissions

```yaml
permissions:
  contents: read
```

### Ticket/comment/PR GitHub permissions

```yaml
permissions:
  contents: write
  issues: write
  pull-requests: write
```

## GitLab adapter

Responsibilities:

- read project metadata,
- read MR context,
- comment on MRs,
- create issues if enabled,
- create branches if enabled,
- commit generated docs/fixes if enabled,
- open merge requests if enabled.

Required permissions depend on the configured GitLab token.

## Platform-neutral interface

```text
PlatformAdapter
  getRepositoryInfo()
  getCurrentCommit()
  getCurrentBranch()
  getPullOrMergeRequestContext()
  listChangedFiles()
  createComment(body)
  createIssue(title, body, labels)
  createBranch(name, baseRef)
  commitFiles(branch, files, message)
  openChangeRequest(branch, title, body)
```

## No mixed-platform assumption

Valid:

- GitHub repo -> GitHub Actions -> GitHub PR comment -> Jira ticket.
- GitLab repo -> GitLab CI -> GitLab MR comment -> Jira ticket.

Invalid:

- GitHub repo -> GitLab MR.
- GitLab repo -> GitHub PR.
- One run creating both GitHub and GitLab platform-native issues for the same repository.

Jira is platform-neutral and may be used with either GitHub or GitLab.
