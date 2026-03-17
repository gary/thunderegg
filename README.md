# README

This service acts as the desktop web frontend for TaskMan, a lightweight task manager.

It follows the Rails Way of development and setup, and my intent was to create a container-first setup for interop with the companion, backend service.

## Requirements

1. Docker
1. Ruby 4.0 or higher

## Setup

1. Ensure that the backend API service (siphon) is running on port 3001

## Running in development

1. Run `bin/setup`
1. Run `bin/rails server`

## Testing

1. Run `bin/rails test`

## Architecture Decisions

We document the project's [architectural decisions](https://en.wikipedia.org/wiki/Architectural_decision) using Architecture Decision Records.
Review the [authoritative source](https://adr.github.io/) and the [ADR1](./docs/arch/decisions/0001-record-architecture-decisions.md) for background and motivation.

### Setup

We use [adr-tools](https://github.com/npryce/adr-tools) for managing ADRs in the project. Install via [Homebrew](https://brew.sh):

1. `brew bundle --file="./Brewfile"`
