# Pipeline examples

Chaos AIbert is designed to run inside CI/CD.

## GitHub Actions: report-only scheduled review

```yaml
name: Chaos AIbert

on:
  schedule:
    - cron: "17 8 * * 1-5"
  workflow_dispatch:

jobs:
  review:
    runs-on: ubuntu-latest
    permissions:
      contents: read
    steps:
      - uses: actions/checkout@v4
        with:
          fetch-depth: 50

      - name: Run Chaos AIbert
        uses: docker://ghcr.io/fezze/chaos-aibert:latest
        env:
          CHAOS_AIBERT_PLATFORM: github
          CHAOS_AIBERT_MODES: code,tests,docs,reliability
          CHAOS_AIBERT_SELECTION: risk-weighted
          CHAOS_AIBERT_AUTONOMY_LEVEL: "0"
          CHAOS_AIBERT_OUTPUTS: markdown,json

      - name: Upload Chaos AIbert report
        uses: actions/upload-artifact@v4
        with:
          name: chaos-aibert-output
          path: chaos-aibert-output/
```

## GitHub Actions: PR review comment

```yaml
name: Chaos AIbert PR Review

on:
  pull_request:
    types: [opened, synchronize, reopened]

jobs:
  review:
    runs-on: ubuntu-latest
    permissions:
      contents: read
      pull-requests: write
    steps:
      - uses: actions/checkout@v4
        with:
          fetch-depth: 50

      - name: Run Chaos AIbert
        uses: docker://ghcr.io/fezze/chaos-aibert:latest
        env:
          CHAOS_AIBERT_PLATFORM: github
          CHAOS_AIBERT_MODES: code,tests,reliability
          CHAOS_AIBERT_SELECTION: changed-file
          CHAOS_AIBERT_AUTONOMY_LEVEL: "1"
          CHAOS_AIBERT_OUTPUTS: markdown,json,platform-comment
          GITHUB_TOKEN: ${{ secrets.GITHUB_TOKEN }}
```

## GitHub Actions: Jira tickets for high-confidence findings

```yaml
name: Chaos AIbert Jira

on:
  schedule:
    - cron: "43 7 * * 1"
  workflow_dispatch:

jobs:
  review:
    runs-on: ubuntu-latest
    permissions:
      contents: read
    steps:
      - uses: actions/checkout@v4
        with:
          fetch-depth: 100

      - name: Run Chaos AIbert
        uses: docker://ghcr.io/fezze/chaos-aibert:latest
        env:
          CHAOS_AIBERT_PLATFORM: github
          CHAOS_AIBERT_MODES: full
          CHAOS_AIBERT_SELECTION: risk-weighted
          CHAOS_AIBERT_AUTONOMY_LEVEL: "2"
          CHAOS_AIBERT_OUTPUTS: markdown,json,jira
          JIRA_BASE_URL: ${{ secrets.JIRA_BASE_URL }}
          JIRA_EMAIL: ${{ secrets.JIRA_EMAIL }}
          JIRA_API_TOKEN: ${{ secrets.JIRA_API_TOKEN }}
          JIRA_PROJECT_KEY: ENG
```

## GitLab CI: report-only scheduled review

```yaml
stages:
  - review

chaos_aibert:
  image: ghcr.io/fezze/chaos-aibert:latest
  stage: review
  variables:
    CHAOS_AIBERT_PLATFORM: gitlab
    CHAOS_AIBERT_MODES: code,tests,docs,reliability
    CHAOS_AIBERT_SELECTION: risk-weighted
    CHAOS_AIBERT_AUTONOMY_LEVEL: "0"
    CHAOS_AIBERT_OUTPUTS: markdown,json
  script:
    - chaos-aibert run
  artifacts:
    when: always
    paths:
      - chaos-aibert-output/
```

## GitLab CI: MR comment

```yaml
stages:
  - review

chaos_aibert_mr:
  image: ghcr.io/fezze/chaos-aibert:latest
  stage: review
  rules:
    - if: '$CI_PIPELINE_SOURCE == "merge_request_event"'
  variables:
    CHAOS_AIBERT_PLATFORM: gitlab
    CHAOS_AIBERT_MODES: code,tests,reliability
    CHAOS_AIBERT_SELECTION: changed-file
    CHAOS_AIBERT_AUTONOMY_LEVEL: "1"
    CHAOS_AIBERT_OUTPUTS: markdown,json,platform-comment
    GITLAB_TOKEN: "$GITLAB_TOKEN"
  script:
    - chaos-aibert run
  artifacts:
    when: always
    paths:
      - chaos-aibert-output/
```
