# ADR 0003: Autonomy is policy-gated

## Status

Proposed

## Context

Chaos AIbert may eventually create tickets, update docs, create branches, and open pull/merge requests.

Uncontrolled autonomy risks spam, unsafe changes, and loss of trust.

## Decision

Autonomous behavior will be controlled by explicit autonomy levels and policy gates.

Default autonomy level is `0`, report-only.

Full autonomy must be explicitly enabled.

## Consequences

Positive:

- safer defaults,
- gradual adoption,
- clear behavior for teams,
- easier security review.

Negative:

- more configuration,
- implementation must enforce policy outside the model response.
