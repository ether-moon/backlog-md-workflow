# Task template

Use this only when the `backlog` CLI is unavailable. Otherwise prefer
`mise x -- backlog task create` so the filename slug, frontmatter, and ID
sequence stay correct.

```markdown
---
id: TASK-{N}
title: {Title}
status: To Do
assignee: []
created_date: '{YYYY-MM-DD HH:MM}'
labels:
  - {domain}
  - {kind}
dependencies: []
priority: {high|medium|low}
---

## Description

{2-4 paragraphs. State the problem first, then the constraints driving the
solution. Cite file paths and stable line numbers — the next agent will
not have your chat context.}

**Current state**

- {file path} — {what it does today}
- {what is missing or wrong}

**Candidate approaches** (only if the choice is non-obvious)

| Option | Pros | Cons |
|---|---|---|
| A | ... | ... |
| B | ... | ... |

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 {verifiable, action-oriented bullet}
- [ ] #2 {...}
- [ ] #3 {...}
<!-- AC:END -->

## Implementation Plan

1. (PR-A) {step — concrete file path or component}
2. (PR-B) {step}
3. (PR-C) {step}

## Implementation Notes

- Estimated difficulty: {S | M | L}
- Dependencies: {TASK-N if any}
- OPEN: {open question — prefix with "OPEN:" so a grep finds it}
```

## Filename

`backlog/tasks/task-{N} - {kebab-or-spaced-title}.md`

`{N}` is the next free integer — count existing files in `backlog/tasks/`
plus one. Backlog.md uses spaces and hyphens in the slug; copy whatever
existing files use.

## Markers to keep verbatim

- `<!-- AC:BEGIN -->` and `<!-- AC:END -->` — Backlog.md parses checkbox
  state from inside this block. Removing them breaks the CLI's AC tracking.
- The frontmatter `---` delimiters must be the first and last lines of the
  YAML block. No leading whitespace.
