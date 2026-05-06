<!--
  Drop-in section for AGENTS.md.
  Insert this *after* your project's existing top matter (Language Policy,
  Project Context, etc.) so the agent reads the higher-priority directives
  first.
-->

## Task Management

The single source of truth for tracked tasks is `backlog/` (Backlog.md,
https://github.com/MrLesk/Backlog.md). The rationale and scope decision live
in `backlog/decisions/decision-1 - Backlog.md-adoption.md` (or your project's
equivalent).

### Creating a task

Pick whichever surface fits — the contents end up in the same files:

- **CLI**: `mise x -- backlog task create "<title>" --priority high --labels frontend,bug --ac "..." --ac "..."`
- **MCP**: any Claude/Cursor session can call the `backlog` MCP tools directly (recommended — easier to fill body and acceptance criteria in one shot)
- **Direct file write**: `backlog/tasks/task-{N} - <title>.md` — match the slug format `backlog` produces.

### Body structure

Each task in `backlog/tasks/` doubles as the design document for its change.
A useful task answers:

- **What** — the scope of change
- **Why** — the problem and the constraints driving this approach
- **How** — the chosen approach as concrete steps (often broken by PR)
- **Alternatives** — other approaches considered, with reason for rejection,
  whenever a non-obvious technical choice is made
- **Open questions** — explicit unknowns the implementer must resolve

If a task is too small to merit any of this, it probably should not be a
task — track it in your in-session todo list instead.

### Frontmatter conventions

| Key | Convention |
|---|---|
| `id` | `TASK-N` (uppercase, as Backlog.md generates) |
| `status` | `"To Do"` / `"In Progress"` / `"Done"` |
| `priority` | `high` / `medium` / `low` |
| `labels` | one **domain** (`frontend` / `backend` / `infra` / `docs`) + one **kind** (`feature` / `bug` / `refactor` / `chore` / `spec`) |

Keep frontmatter values in English — that is what the Backlog.md CLI/MCP
parser expects. Body language follows your project's documentation policy.

### Status flow

`drafts/` (idea, not scheduled) → `tasks/` (To Do / In Progress) →
`archive/` (cancelled or superseded) **or** `completed/` (Done).

Drafts have no `status:` and do not appear on the active board. Move from
drafts to tasks only when the work is ready to be scheduled.

### Decisions vs tasks

- `backlog/tasks/` — what to do. Any agent may author and edit.
- `backlog/decisions/` — what was decided across tasks. Agents may draft a
  decision file, but `status: accepted` is a human signal. Default new
  decisions to `status: proposed`. Set `accepted` only after the user
  confirms in chat.

### Multi-task PRs

There is no "one task = one PR" rule. Group related tasks into a single PR
when they touch the same code paths and tests. List the closed `TASK-N`
IDs in the PR description so reviewers can map the diff back to the design
docs.

### Re-running `backlog init`

If you ever need to re-run `backlog init` (e.g. after a major Backlog.md
upgrade), use these flags so it does not regenerate `AGENTS.md` /
`CLAUDE.md` / `.cursorrules` and clobber your hand-curated content:

```bash
mise x -- backlog init "<project-name>" \
  --integration-mode mcp \
  --defaults \
  --auto-open-browser false \
  --check-branches false \
  --include-remote false
```

### First-time install behind a corporate npm proxy

Some corporate npm proxies do not mirror `backlog.md`. If the standard
`mise install` fails with a 404 or registry error, override once with the
public registry:

```bash
npm_config_registry=https://registry.npmjs.org/ mise install
```

After the first install the binary is cached locally — subsequent updates
work normally.

### Relationship to other workflow tools

If your project uses `.agent-atelier/` (or any similar local-only execution
loop), keep them as separate concerns:

- **Backlog.md** — specifications and tasks (committed to git).
- **`.agent-atelier/`** — local execution-loop state (gitignored).

When new work appears, create a `backlog/tasks/` entry first. The execution
loop, if used, derives its work items from there.
