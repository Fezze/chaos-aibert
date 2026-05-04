# Jira integration

Jira is the initial ticket-system integration target.

Jira must be implemented as an output adapter, not as a core dependency. The core review engine should not know Jira-specific details.

## Responsibilities

The Jira adapter creates tickets from normalized findings when policy allows.

It should map:

- finding title -> Jira summary,
- finding body -> Jira description,
- severity -> priority,
- labels -> Jira labels,
- repository metadata -> custom fields or links,
- PR/MR link -> remote link,
- run artifact link -> ticket reference.

## Configuration

```yaml
outputs:
  jira:
    enabled: true
    baseUrl: "https://example.atlassian.net"
    projectKey: "ENG"
    issueType: "Task"
    minSeverity: high
    minConfidence: high
    labels:
      - chaos-aibert
      - ai-review
    priorityMapping:
      critical: Highest
      high: High
      medium: Medium
      low: Low
```

## Environment variables

```bash
JIRA_BASE_URL=https://example.atlassian.net
JIRA_EMAIL=bot@example.com
JIRA_API_TOKEN=***
JIRA_PROJECT_KEY=ENG
```

## Ticket body template

```md
## Summary
{{summary}}

## Target
- Repository: {{repository}}
- Commit: {{commit}}
- Path: {{path}}
- Review mode: {{mode}}

## Severity
{{severity}}

## Confidence
{{confidence}}

## Evidence
{{evidence}}

## Risk
{{risk}}

## Suggested fix
{{suggestedFix}}

## Suggested tests / verification
{{suggestedTests}}

## Chaos AIbert run
{{runLink}}
```

## Deduplication

Before creating a Jira ticket, the adapter should optionally search for existing open tickets with:

- same repository,
- same target path,
- same finding title or stable finding fingerprint.

If a matching ticket exists, the adapter should comment on the existing ticket instead of creating a duplicate.

## Modular future

Future ticket adapters should reuse the same output interface:

```text
TicketOutputAdapter
  canHandle(finding, policy)
  createTicket(finding)
  updateExistingTicket(finding, ticketId)
```
