# Output model

Chaos AIbert uses a normalized finding model before routing output.

## Finding schema

```json
{
  "id": "finding-001",
  "runId": "2026-05-04T08-17-00Z-abc123",
  "target": {
    "path": "src/main/java/com/example/StockMovementPublisher.java",
    "symbol": "StockMovementPublisher",
    "language": "java"
  },
  "mode": "reliability",
  "type": "CREATE_TICKET",
  "severity": "high",
  "confidence": "high",
  "title": "Retry may publish duplicate stock movement commands",
  "summary": "The retry policy wraps publishing, but the idempotency key appears to be generated per attempt.",
  "evidence": [
    {
      "path": "src/main/java/com/example/StockMovementPublisher.java",
      "lines": "42-67",
      "note": "Retry wraps publish call. Event id is created inside retried operation."
    }
  ],
  "risk": "A timeout after downstream receive may cause a retry with a new command id, producing duplicate stock movement.",
  "suggestedFix": "Generate a stable command id before entering the retry block and reuse it across attempts.",
  "suggestedTests": [
    "Timeout followed by success should reuse the same idempotency key.",
    "Duplicate command id should be ignored or rejected downstream."
  ],
  "destinations": [
    "markdown",
    "jira"
  ],
  "labels": [
    "reliability",
    "idempotency"
  ]
}
```

## Severity

| Severity | Meaning |
|---|---|
| `low` | Useful improvement, limited risk. |
| `medium` | Real maintainability or correctness concern. |
| `high` | Plausible production, data, security, or delivery risk. |
| `critical` | Immediate risk requiring human attention. |

## Confidence

| Confidence | Meaning |
|---|---|
| `low` | Plausible but weakly supported. Should not create tickets automatically. |
| `medium` | Supported by evidence but needs human confirmation. |
| `high` | Strong evidence and concrete remediation. |

## Output destinations

### Markdown

Human-readable report saved as pipeline artifact.

### JSON

Machine-readable output for custom automation.

### Jira

Creates tickets when policy allows.

### GitHub / GitLab issue

Optional platform-native issue output.

### PR/MR comment

For change-triggered reviews.

### Branch/PR/MR

For autonomous documentation updates or proposed fixes.

## Deduplication

The classifier should merge findings when they refer to the same root issue.

Example:

- `tests` mode finds missing duplicate-message test.
- `reliability` mode finds missing idempotency.

These may become one high-quality reliability finding with suggested tests, not two tickets.
