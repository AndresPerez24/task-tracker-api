# Task Tracker API

Rails 7 API-only backend for our Task Tracker.

## What We Are Building Right Now

Current phase: **MVP backend foundation**.

This repository currently focuses on:
- creating tasks
- listing tasks
- keeping API responses stable for frontend integration
- establishing testing and engineering conventions early

## Tech Stack

- **Framework**: Ruby on Rails 7.2 (API mode)
- **Database**: SQLite3
- **Testing**: RSpec + FactoryBot
- **Linting**: RuboCop (Rails Omakase)

## Current Scope (Implemented)

- `POST /tasks` - create a task (`description` required)
- `GET /tasks` - list all tasks ordered by `created_at DESC`

### Current Data Model

`Task`
- `id`
- `description` (required)
- `created_at`
- `updated_at`

## Next Scope (Planned)

- `PATCH /tasks/:id` for status/description updates
- `DELETE /tasks/:id`
- pagination for list endpoints
- consistent error envelope for all failure paths

## Quick Start

```bash
# Install dependencies
bundle install

# Setup database
bundle exec rails db:create db:migrate

# Run test suite
bundle exec rspec

# Start server
bundle exec rails server
```

API base URL: `http://localhost:3000`

## API Examples (Current)

### POST /tasks

```bash
curl -X POST http://localhost:3000/tasks \
  -H "Content-Type: application/json" \
  -d '{"task":{"description":"Buy groceries"}}'
```

Success (`201`):

```json
{
  "id": 1,
  "description": "Buy groceries",
  "created_at": "2024-12-05T07:39:11.000Z",
  "updated_at": "2024-12-05T07:39:11.000Z"
}
```

Validation error (`422`):

```json
{
  "errors": ["Description can't be blank"]
}
```

### GET /tasks

```bash
curl http://localhost:3000/tasks
```

Success (`200`):

```json
[
  {
    "id": 2,
    "description": "Second task",
    "created_at": "2024-12-05T08:00:00.000Z",
    "updated_at": "2024-12-05T08:00:00.000Z"
  },
  {
    "id": 1,
    "description": "First task",
    "created_at": "2024-12-05T07:00:00.000Z",
    "updated_at": "2024-12-05T07:00:00.000Z"
  }
]
```

## Frontend Integration (Current)

- CORS is configured for development usage.
- Use JSON payloads with `Content-Type: application/json`.

```javascript
// Create task
const created = await fetch("http://localhost:3000/tasks", {
  method: "POST",
  headers: { "Content-Type": "application/json" },
  body: JSON.stringify({ task: { description: "New task" } })
}).then((r) => r.json());

// List tasks
const tasks = await fetch("http://localhost:3000/tasks").then((r) => r.json());
```

## Engineering Workflow

```bash
# Test
bundle exec rspec

# Lint
bundle exec rubocop
```

Conventions we are following in this project:
- explicit design principles (`SOLID`, `DRY`, `KISS`, `YAGNI`)
- test changes as API contracts (success + failure paths)
- small, safe, reviewable changes

## Agent Conventions in This Repo

- `AGENT.md` is the source of truth for coding conventions.
- `CLAUDE.md` points Claude-compatible agents to `AGENT.md`.
- `skills/` contains portable `SKILL.md` prompts for common workflows:
  - debugging
  - safe implementation
  - code review

## Notes

This README intentionally describes the **current execution scope**.  
As features are delivered, update "Current Scope" and "Next Scope" to keep this document operational.
