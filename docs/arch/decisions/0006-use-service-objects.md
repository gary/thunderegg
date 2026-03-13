# 5. Use Service Objects

Date: 2026-03-13

## Status

Accepted

## Context

Integrating the first (Task) API underscored the need for a better way to manage complexity and keep our controller layer "thin". 

## Decision

We will introduce [Service objects](https://www.toptal.com/ruby-on-rails/rails-service-objects-tutorial)--a pattern for organizing business logic that does not fit into either a model or controller--into a the code base in `app/services`. Services will inherit from `ApplicationService` to ensure interface consistency--following the usage patterns on the Rails side.

## Consequences

Introducing a new organization pattern increases the cognitive complexity of working in the code base.
