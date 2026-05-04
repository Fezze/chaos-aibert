# Target selection

Target selection defines what Chaos AIbert reviews in a given run.

## Selection strategies

### `random-file`

Selects a random file from allowed paths.

Useful for early MVP and low-cost daily sampling.

### `random-class`

Selects a random class-like source unit.

Requires language-aware parsing or filename conventions.

### `changed-file`

Selects from files changed in the current branch, PR, or MR.

Useful for pull request workflows.

### `changed-module`

Selects a module affected by recent changes and reviews the module context rather than only one file.

### `risk-weighted`

Selects using weighted randomness.

Possible signals:

- high cyclomatic complexity,
- large file size,
- many callers,
- low or missing test coverage,
- recent churn,
- old code in active area,
- touches external systems,
- touches database migrations,
- touches authentication or authorization,
- has TODO/FIXME comments,
- repeatedly appears in incidents,
- public API boundary,
- queue/event/message boundary.

### `critical-path`

Selects from configured critical paths.

Example:

```yaml
criticalPaths:
  - src/main/java/com/example/payments/**
  - src/main/java/com/example/orders/**
  - db/migrations/**
```

### `docs-drift`

Selects code and documentation pairs where drift is likely.

Signals:

- code changed but README did not,
- API contract changed but docs did not,
- config keys changed but docs did not,
- migrations changed but operational docs did not.

### `manual-target`

Reviews a target explicitly configured by the user.

Example:

```bash
chaos-aibert run --target src/main/java/com/example/StockMovementPublisher.java
```

## Exclusions

Common exclusions:

```yaml
exclude:
  - "**/node_modules/**"
  - "**/build/**"
  - "**/target/**"
  - "**/.git/**"
  - "**/dist/**"
  - "**/*.min.js"
  - "**/generated/**"
```

## Weighting example

```yaml
selection:
  strategy: risk-weighted
  maxTargets: 1
  weights:
    recentlyChanged: 3
    noNearbyTests: 4
    highComplexity: 5
    externalIntegration: 5
    databaseMigration: 4
    publicApi: 4
    todoFixme: 2
```

## Deterministic replay

Every run should record:

- selected target,
- selection strategy,
- random seed,
- repository commit SHA,
- configuration hash.

This allows the same review to be replayed.
