# AGENTS.md

`backlog-md-workflow` — Backlog.md task management workflow as a Claude Code plugin.

## Plugin Structure

- `plugins/backlog-md-workflow/skills/` — three skills: `setup`, `conventions`, `task-create`
- `plugins/backlog-md-workflow/hooks/` — UserPromptSubmit hook that surfaces a one-line reminder when the host repo has Backlog.md installed
- `plugins/backlog-md-workflow/scripts/backlog-md-workflow` — CLI helpers (`status`, `check`, `install-public-registry`, `init-safe`)
- `plugins/backlog-md-workflow/assets/` — drop-in markdown files copied into target repos:
  - `agents-md-section.md` — section to inject into a target repo's `AGENTS.md`
  - `conventions.md` — drop-in for `.ai/memories/`, `.claude/memories/`, or `docs/agents/`
  - `task-template.md` — fallback skeleton for new tasks when the `backlog` CLI is unavailable

## Skill Format

Every skill is a `SKILL.md` with YAML frontmatter:

```yaml
---
name: skill-name
description: "When to trigger + what it does"
argument-hint: "[optional args]"
---
```

Followed by markdown sections: When This Skill Runs, Prerequisites, Allowed Tools, Input, Why this skill exists, Execution Steps, Error Handling, Constraints.

## Skill Triggering

Descriptions are written to be slightly "pushy" because Claude tends to under-trigger:

- `setup` — fires on "set up backlog", "install backlog", "register MCP server"
- `conventions` — fires whenever the agent is about to write to `backlog/tasks/`, `backlog/drafts/`, or `backlog/decisions/`, or when the user is deliberating whether work belongs in a tracked task at all
- `task-create` — fires on "create a task", "file this in the backlog", "write up X as a task"

The descriptions intentionally overlap a little — `task-create` mentions `conventions` and `setup` so the model picks the right one.

## Testing

```bash
bash tests/all.sh
```

The test suite validates:
- `marketplace.json` and `plugin.json` JSON validity and required fields
- All `SKILL.md` files have valid YAML frontmatter with `name` and `description`
- Hooks JSON is parseable
- The CLI script responds to `version`
- All three asset files exist

## Origin

Extracted from the `fame` repository's Backlog.md adoption (PR #137). The
operating conventions started as a `.ai/memories/task_management.md` file
pruned by the `guarding-agent-directives` 5-question gate — only the items
that pass "novel + non-obvious + recurring + actionable + project-specific"
made it into this plugin's `conventions` skill.
