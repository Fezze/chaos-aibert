# Configuration

Chaos AIbert should be configurable by file and environment variables.

Default file:

```text
.chaos-aibert.yml
```

## Complete example

```yaml
platform: github

selection:
  strategy: risk-weighted
  maxTargets: 1
  include:
    - "src/**"
    - "test/**"
    - "tests/**"
    - "docs/**"
  exclude:
    - "**/node_modules/**"
    - "**/build/**"
    - "**/target/**"
    - "**/dist/**"
    - "**/generated/**"
  weights:
    recentlyChanged: 3
    noNearbyTests: 4
    highComplexity: 5
    externalIntegration: 5
    databaseMigration: 4
    publicApi: 4
    todoFixme: 2

modes:
  - code
  - tests
  - docs
  - reliability

context:
  maxTokens: 60000
  includeTests: true
  includeDocs: true
  includeGitHistory: true
  includeCallers: true
  includeCallees: true
  includeCi: false

findings:
  minConfidence: medium
  suppressStyleOnly: true
  requireEvidence: true
  deduplicate: true

autonomy:
  level: 0
  minSeverityForTicket: high
  minConfidenceForTicket: high
  allowJiraTickets: false
  allowPlatformIssues: false
  allowBranches: false
  allowSourceChanges: false
  allowDocsChanges: false
  allowMerge: false
  allowedMutationPaths:
    - "src/**"
    - "test/**"
    - "tests/**"
    - "docs/**"
  protectedPaths:
    - ".github/workflows/**"
    - ".gitlab-ci.yml"
    - "infra/**"
    - "db/migrations/**"

outputs:
  markdown:
    enabled: true
    path: chaos-aibert-output/report.md
  json:
    enabled: true
    path: chaos-aibert-output/findings.json
  jira:
    enabled: false
    projectKey: ENG
    issueType: Task
    minSeverity: high
    minConfidence: high
```
