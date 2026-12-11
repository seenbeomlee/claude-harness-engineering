#!/usr/bin/env bash
# Inject the project's progress file into context at session start, so a fresh
# session can pick up where the last one stopped (long-running agent handoff).
f="${CLAUDE_PROJECT_DIR:-.}/claude-progress.md"
[ -f "$f" ] || exit 0
echo "## Previous session handoff (claude-progress.md)"
head -n 80 "$f"
echo
echo "## Recent commits"
git -C "${CLAUDE_PROJECT_DIR:-.}" log --oneline -10 2>/dev/null || true
