# 3. Prefer Validation Using Rails

Date: 2026-03-05

## Status

Accepted

## Context

Concession for time.

Validation (combined with Database-level stuff) is important for reasons.

## Decision

Use Rails-side validation because for its ease of use and excellent UX/UI.

## Consequences

Other, non-web services will either have to roll their own validation, or there will need to be a future refactor of this service-exclusive validation into a new validation service, etc. reasons.
