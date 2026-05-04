# Autonomy model

Chaos AIbert supports multiple autonomy levels.

Autonomy must be explicit, configurable, and guarded.

## Levels

### Level 0: Report only

Allowed:

- create Markdown report,
- create JSON report,
- upload pipeline artifacts.

Not allowed:

- comments,
- tickets,
- branches,
- commits,
- PRs/MRs.

Recommended default.

### Level 1: Comment only

Allowed:

- Level 0 actions,
- PR/MR comments,
- pipeline summary comments.

Not allowed:

- external tickets,
- code changes,
- documentation branches.

### Level 2: Ticket creation

Allowed:

- Level 1 actions,
- Jira ticket creation,
- GitHub/GitLab issue creation if configured.

Ticket creation requires:

- severity >= configured threshold,
- confidence >= configured threshold,
- evidence present,
- suggested fix present,
- destination policy allows ticket creation.

### Level 3: Documentation branch

Allowed:

- Level 2 actions,
- create branch with documentation-only changes,
- open PR/MR for docs updates.

Not allowed:

- source-code changes.

### Level 4: Suggested fix branch

Allowed:

- Level 3 actions,
- source-code changes in allowed paths,
- test additions,
- open PR/MR with proposed fix.

Not allowed:

- merging PRs/MRs,
- modifying protected files,
- changing deployment/secrets without explicit policy.

### Level 5: Full autonomous maintenance

Allowed:

- Level 4 actions,
- chain follow-up review after generated change,
- create related tickets,
- update docs and tests together,
- optionally request reviewers.

Still not allowed by default:

- merge without human approval,
- change secrets,
- delete data/migrations,
- alter production deployment policy,
- bypass branch protection.

## Policy example

```yaml
autonomy:
  level: 2
  requireEvidence: true
  minSeverityForTicket: high
  minConfidenceForTicket: high
  allowJiraTickets: true
  allowPlatformIssues: false
  allowBranches: false
  allowSourceChanges: false
  protectedPaths:
    - ".github/workflows/**"
    - ".gitlab-ci.yml"
    - "infra/**"
    - "db/migrations/**"
```

## Full autonomy example

```yaml
autonomy:
  level: 5
  requireEvidence: true
  minSeverityForTicket: medium
  minConfidenceForTicket: high
  allowJiraTickets: true
  allowPlatformIssues: true
  allowBranches: true
  allowSourceChanges: true
  allowDocsChanges: true
  allowTestChanges: true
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
```

## Autonomous chaining

In high-autonomy mode, Chaos AIbert may perform follow-up actions:

1. Review target.
2. Create proposed fix branch.
3. Run local tests if configured.
4. Review its own diff.
5. Open PR/MR.
6. Create Jira ticket linked to PR/MR.
7. Add summary comment.

Each step must pass policy gates.
