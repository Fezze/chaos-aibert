# Roadmap

## Phase 0: Documentation

- Define concept.
- Define review modes.
- Define autonomy model.
- Define platform integrations.
- Define output model.
- Define pipeline examples.

## Phase 1: Report-only MVP

- Docker image.
- CLI entrypoint.
- GitHub Actions support.
- GitLab CI support.
- Repository scanner.
- Random/risk-weighted target selection.
- Context collector for target, tests, docs, git metadata.
- AI review runner.
- Markdown and JSON reports.

No external mutations.

## Phase 2: Platform comments

- GitHub PR comments.
- GitLab MR comments.
- Pipeline summary comment.
- Finding deduplication.
- Configurable comment verbosity.

## Phase 3: Jira ticket output

- Jira adapter.
- Ticket templates.
- Priority mapping.
- Duplicate detection.
- Links to pipeline artifacts and PR/MR.

## Phase 4: Documentation autonomy

- Generate docs-only branch.
- Open PR/MR with stale-doc fixes.
- Self-review generated docs diff.
- Restrict changes to docs paths.

## Phase 5: Suggested code/test fixes

- Generate branches with tests or small code fixes.
- Open PR/MR.
- Run configured tests.
- Self-review generated diff.
- Never merge automatically by default.

## Phase 6: Full autonomous maintenance

- Multi-step plans.
- Ticket + branch + PR/MR chaining.
- Reviewer assignment.
- Follow-up review scheduling.
- Strong policy enforcement.
