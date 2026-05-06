#!/bin/bash
set -euo pipefail

# UserPromptSubmit hook for backlog-md-workflow.
#
# Goal: when the user is in a repository that already has Backlog.md installed,
# inject a one-line reminder so the agent knows tasks/decisions/drafts exist
# and that the conventions skill is available.
#
# Fast-exit when there is nothing to report — this hook fires on every prompt.

ROOT=""
if command -v git >/dev/null 2>&1; then
  ROOT=$(git rev-parse --show-toplevel 2>/dev/null || true)
fi

if [ -z "$ROOT" ] || [ ! -d "$ROOT/backlog/tasks" ]; then
  exit 0
fi

# Count active vs done tasks for a useful at-a-glance signal.
ACTIVE=$(find "$ROOT/backlog/tasks" -maxdepth 1 -name "*.md" 2>/dev/null | wc -l | tr -d ' ')
DRAFTS=$(find "$ROOT/backlog/drafts" -maxdepth 1 -name "*.md" 2>/dev/null | wc -l | tr -d ' ')

if [ "$ACTIVE" -eq 0 ] && [ "$DRAFTS" -eq 0 ]; then
  exit 0
fi

cat <<EOF
{
  "additionalContext": "This repository uses Backlog.md for task management. Active tasks: ${ACTIVE} in backlog/tasks/, ${DRAFTS} in backlog/drafts/. Run \`backlog task list\` for a board view. The plugin's \`conventions\` skill captures when to create tasks vs todos, how tasks double as design documents, and decision-acceptance authority."
}
EOF
