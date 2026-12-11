---
name: progress-handoff
description: Update claude-progress.md at the end of a work session (or before a context reset) so the next session can resume with no memory. Use when wrapping up, before /clear or compaction, or when the user says "handoff", "save progress", or "인계".
---

# Progress handoff

Long-running agents work in discrete sessions; each new session starts with no memory.
A structured handoff file plus git history lets the next session get up to speed fast.

## Steps
1. Read `claude-progress.md` at the project root. If it does not exist, create it from the structure below.
2. Check what actually happened this session: `git status`, `git log --oneline -10`, and the test/build result if one exists. Record only what you verified.
3. Rewrite the file (keep it under ~80 lines; older detail belongs in git history):
   - **Goal**: one or two lines, unchanged unless the user changed it.
   - **Status**: done / in progress / blocked, with the verifying evidence (test command and result).
   - **Feature list**: checkbox list; tick an item only when it is verified end to end.
   - **Next steps**: the 1–3 most important next actions, concrete enough to start without re-reading the whole repo.
   - **Gotchas**: traps discovered this session (env quirks, flaky tests, decisions and their reasons).
   - **Last updated**: date and the latest commit hash.
4. If there are uncommitted changes that belong together, suggest a commit; do not commit unless the user asked.
5. Report the new Next steps to the user in two or three lines.

## Structure
```markdown
# Progress
## Goal
## Status
## Feature list
- [ ] ...
## Next steps
1. ...
## Gotchas
## Last updated
```
