# Docker runtime

Chaos AIbert should run as a Docker image so that repositories can use it without installing local dependencies in CI.

## Image

Planned image:

```text
ghcr.io/fezze/chaos-aibert:latest
```

## Entrypoint

```bash
chaos-aibert run
```

## Runtime contract

The container expects:

- repository checked out into the working directory,
- CI environment variables available,
- platform token available if comments/issues/branches are enabled,
- model provider credentials available if using external AI,
- optional local model endpoint if using self-hosted inference.

## Example local run

```bash
docker run --rm \
  -v "$PWD:/repo" \
  -w /repo \
  -e CHAOS_AIBERT_PLATFORM=github \
  -e CHAOS_AIBERT_MODES=code,tests,docs,reliability \
  -e CHAOS_AIBERT_AUTONOMY_LEVEL=0 \
  ghcr.io/fezze/chaos-aibert:latest \
  chaos-aibert run
```

## Configuration file

Default config path:

```text
.chaos-aibert.yml
```

Example:

```yaml
platform: github
selection:
  strategy: risk-weighted
  maxTargets: 1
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
autonomy:
  level: 0
outputs:
  markdown:
    enabled: true
  json:
    enabled: true
```

## Environment variable override

Environment variables should override config file values for CI convenience.

Examples:

```bash
CHAOS_AIBERT_PLATFORM=github
CHAOS_AIBERT_MODES=code,tests,reliability
CHAOS_AIBERT_SELECTION=risk-weighted
CHAOS_AIBERT_AUTONOMY_LEVEL=2
CHAOS_AIBERT_OUTPUTS=markdown,json,jira
```

## Output directory

Default output directory:

```text
chaos-aibert-output/
```

Expected files:

```text
chaos-aibert-output/
  report.md
  findings.json
  run-metadata.json
```
