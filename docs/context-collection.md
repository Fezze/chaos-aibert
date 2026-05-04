# Context collection

The quality of AI review depends heavily on context.

Chaos AIbert should collect enough context to make grounded claims without sending the entire repository unless explicitly configured.

## Context layers

### Layer 1: Target content

Always include:

- selected file content,
- path,
- language,
- file size,
- repository root-relative location.

### Layer 2: Nearby code

Include when available:

- imports,
- referenced classes,
- direct callers,
- direct callees,
- sibling files in the same package/module,
- dependency manifest.

### Layer 3: Tests

Include:

- direct test file by naming convention,
- tests in corresponding test package,
- tests mentioning the class/function name,
- contract/integration tests if discovered.

### Layer 4: Documentation

Include:

- nearest README,
- top-level README,
- docs mentioning the target name,
- ADRs mentioning related concepts,
- OpenAPI/GraphQL/protobuf contracts if relevant.

### Layer 5: Runtime and operations

Include:

- config keys used by the target,
- environment variable references,
- CI/CD files if target affects pipeline behavior,
- deployment manifests,
- observability configuration,
- dashboards/alerts only if discoverable from repo.

### Layer 6: Git history

Include:

- recent commits touching the target,
- last modified date,
- authorship summary,
- whether code changed without related tests/docs.

## Context budget

Context collection must respect a budget.

Example:

```yaml
context:
  maxTokens: 60000
  includeGitHistory: true
  includeTests: true
  includeDocs: true
  includeCallers: true
  includeCallees: true
  includeCi: false
```

When the context budget is exceeded, prefer:

1. target file,
2. direct tests,
3. direct contracts,
4. direct callers/callees,
5. nearest docs,
6. recent changes,
7. broader documentation.

## Evidence requirement

Review prompts should instruct the model to make claims only when supported by collected context.

A finding without evidence should be downgraded or discarded by the classifier.
