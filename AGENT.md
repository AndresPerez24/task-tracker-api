# Task Tracker API Agent Conventions

This file defines project-wide conventions for any coding agent (Claude, Cursor, Codex, etc.).

## Project Context
- Stack: Ruby on Rails 7 API, RSpec, FactoryBot.
- Project maturity: greenfield; prioritize clear foundations and long-term maintainability.

## Core Engineering Principles
- Apply `SOLID` pragmatically:
  - `S`: one reason to change per class/module.
  - `O`: extend behavior with new objects instead of risky edits to stable code.
  - `L`: subtype behavior must remain compatible with parent contracts.
  - `I`: keep interfaces focused; avoid "god" classes and broad APIs.
  - `D`: depend on abstractions at boundaries, not concrete infrastructure details.
- Apply `DRY` to repeated domain logic; avoid duplication that increases drift risk.
- Keep `KISS`: choose straightforward designs over clever implementations.
- Use `YAGNI`: avoid speculative features and abstractions.

## Greenfield Conventions
- Establish explicit naming, boundaries, and patterns early.
- Keep controllers thin; move complex domain logic to models/services as needed.
- Add dependencies only for clear value (security, reliability, or meaningful simplification).

## Rails API Standards
- Use `ActionController::API`, RESTful routes, and strong params (`require` + `permit`).
- Validate input at boundaries and fail fast on invalid data.
- Return consistent JSON payloads with correct HTTP status codes.
- Handle expected errors explicitly; do not silently rescue unexpected exceptions.

## Data and Transaction Safety
- Wrap related multi-write operations in `ApplicationRecord.transaction`.
- Keep transactions short and free of external I/O.
- Prevent N+1 queries and unnecessary full scans.
- Add indexes based on actual query patterns.

## Testing Standards (RSpec)
- Treat tests as behavioral contracts.
- Add or update tests for all changed behavior paths.
- For each changed endpoint/model rule include:
  - one happy/success case
  - one invalid/error/edge case
- Prefer request specs for API contract behavior (status, JSON shape, error envelope).
- Prefer model specs for domain validations/rules.
- Keep tests deterministic (no fragile ordering/time assumptions).
- Use `FactoryBot` factories from `spec/factories`.
- Assert observable outcomes (JSON/status/persistence), not internals.

## Change Hygiene
- Do not fabricate APIs, gems, or modules that do not exist.
- If requirements are ambiguous, choose the safest convention-backed approach or ask.
- Avoid unrelated refactors unless directly tied to correctness or maintainability.
- Never revert user-owned changes unless explicitly requested.

## Verification Before Finishing
- Run targeted tests for touched behavior when possible.
- For broader confidence, run:
  - `bundle exec rspec`
  - `bundle exec rubocop` (if configured)
