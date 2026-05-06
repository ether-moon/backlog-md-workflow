# Task Management

Operational tooling lives in AGENTS.md "Task Management". This document
captures the *when* and *why* — decisions agents must make every session.

## When to Create a Backlog Task

Create a task when ANY of:

- Work spans ≥ 2 files OR ≥ 1 day of effort
- Work needs cross-session memory (next agent picks up where you left off)
- Acceptance criteria must be tracked
- The change warrants a design rationale (alternatives, trade-offs, constraints)
- It belongs to a roadmap initiative (a phase, a milestone, a planned cleanup)

Do NOT create a task when:

- Single trivial fix that ships in the current session
- The intent is "remember this someday" — that goes in `backlog/drafts/`,
  not `backlog/tasks/`
- A larger task already covers it — extend that task's Implementation Plan
  instead of fragmenting

When in doubt, prefer NOT creating. `backlog/tasks/` is active work; idle
ideas go to `drafts/`.

## Tasks Double as Design Documents

Each task in `backlog/tasks/` is also the design document for its change.
Description + Implementation Plan together must answer:

- **What**: the scope of change
- **Why**: the problem and the constraints driving this approach
- **How**: the chosen approach, as concrete steps
- **Alternatives**: other approaches considered, with reason for rejection,
  whenever a non-obvious technical choice is made
- **Open questions**: explicit unknowns the implementer must resolve

When a task touches multiple subsystems or chooses between viable approaches,
include a comparison table or enumerated candidates.

If a task is too small to merit design discussion, it probably should not be
a task — see "When to Create" above.

## Tasks Are Permanent Record

Tasks are the project's design history. Future agents read closed tasks to
understand what was decided and why.

- Write each task self-contained — do not rely on chat context.
- Cite file paths and (where stable) line numbers, not "the file we just
  edited."
- After a task is `Done`, do NOT rewrite the original Description, Acceptance
  Criteria, or Implementation Plan retroactively. Append divergence as
  Implementation Notes at the bottom of the file.

## Tasks vs Decisions Authority

- `backlog/tasks/` — what to do. Any agent may author and edit.
- `backlog/decisions/` — what was decided across tasks. Agents may draft a
  decision file, but `status: accepted` is a human signal. Set it only after
  the user confirms in chat. Default new decisions to `status: proposed`.

## Multi-task PRs Are Allowed

There is no "one task = one PR" rule. Group tasks into a PR when their
changes touch the same code paths and tests, and list the closed TASK-IDs
in the PR description.
