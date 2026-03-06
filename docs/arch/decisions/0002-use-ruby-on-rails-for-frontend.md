# 2. Use Ruby on Rails for Frontend

Date: 2026-03-05

## Status

Accepted

## Context

I understand that the design ask is to create a frontend web service that database-less, and imperative shell<sup><a id="fnr.3" class="footref" href="#fn.1" role="doc-backlink">3</a></sup>-adjacent in that it is to access a CRUD API from a separate service. This leaves the door open for using one (or many) ways to design a solution.

## Decision

We are preferring Ruby for frontend for reasons:

- Ruby (and Rails) is gary's preferred choice for CRUD problems
- Rails Way approach to JavaScript
- Rails Way optimizes for development speed IMO

## Consequences

None foreseen at the time of this writing.

## Footnotes

<sup><a id="fn.1" href="#fnr.1".1</a></sup> <https://www.destroyallsoftware.com/talks/boundaries>
