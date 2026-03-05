# 3. Model API Integrations the Rails Way

Date: 2026-03-05

## Status

Accepted

## Context

The assessment wants us to build a CRUD application with microservices.

Our previous choice of Rails in [ADR2](./0002-use-ruby-on-rails-for-frontend.md) implies the Rails Way, which favors [monoliths](https://signalvnoise.com/svn3/the-majestic-monolith/) over microservices by default.

## Decision

To balance organization and ease of development/testing with the Rails Way, we will model microservice integrations like so:

- Store them first class in `apps/apis`, which requires no additional Rails configuration
- Treat integrations as light wrappers around the microservices that they call à la SRP

## Consequences

We must use ActiveModel (instead of ActiveRecord) across this frontend application.

This modeling choices favors a [Top-down](https://en.wikipedia.org/wiki/Bottom-up_and_top-down_approaches) approach to building integrations.
