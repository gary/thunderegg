# README

This service acts as the desktop web frontend for TaskMan, a lightweight task manager.

## 

It follows the Rails Way of development and setup, and my intent was to create a container-first setup for interop with the companion, backend service.

## Setup

1. If you are new to Ruby/Rails, read [Getting Started with Rails](https://guides.rubyonrails.org/getting_started.html)
1. [Install Ruby on Rails](https://guides.rubyonrails.org/install_ruby_on_rails.html)

## Running in development

    bin/setup
    bin/rails server

## Testing

    bin/rails test

## Architecture Decisions

We document the project's [architectural decisions](https://en.wikipedia.org/wiki/Architectural_decision) using Architecture Decision Records.
Review the [authoritative source](https://adr.github.io/) and the [ADR1](./docs/arch/decisions/0001-record-architecture-decisions.md) for background and motivation.

### Setup

We use [adr-tools](https://github.com/npryce/adr-tools) for managing ADRs in the project. Install via [Homebrew](https://brew.sh):

1. `brew bundle --file="./Brewfile"`
