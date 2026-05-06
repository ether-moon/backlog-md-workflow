# Changelog

## [0.1.0] - 2026-05-06

### Added

- Initial plugin scaffold extracted from the `fame` repository's Backlog.md adoption (PR #137).
- `setup` skill — idempotent installer for Backlog.md in a target repository (mise tool, MCP server registration, `.gitignore`, AGENTS.md section).
- `conventions` skill — operating wisdom that distinguishes Backlog tasks from ephemeral todo lists, treats tasks as design documents, and gates `decisions/` accept authority to humans.
- `task-create` skill — guided authoring of a Backlog task with Description, Acceptance Criteria, Implementation Plan, Alternatives table, and Open Questions.
- `backlog-md-workflow` CLI — diagnostic helpers (`status`, `check`, `install-public-registry`, `init-safe`).
