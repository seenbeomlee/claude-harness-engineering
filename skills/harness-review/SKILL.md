---
name: harness-review
description: Audit the current project's Claude Code harness (CLAUDE.md, .claude/settings.json, hooks, skills, subagents, progress files) against current Anthropic guidance and suggest what to add, fix, or remove. Use when the user asks to review/upgrade their Claude setup, after a new model release, or says "harness review" / "하네스 점검".
disable-model-invocation: true
---

# Harness review

The goal is a lean harness: add structure only where it pays off, and remove scaffolding the current model no longer needs.

## 1. Inventory (read-only)
Collect what exists, without changing anything:
- `CLAUDE.md` / `AGENTS.md` (root and nested), `.claude/settings.json`, `.claude/settings.local.json`
- `.claude/skills/`, `.claude/agents/`, hooks in settings, `.mcp.json`
- progress/handoff files (`claude-progress.md`, `claude-progress.txt`), test and build commands

## 2. Check against these questions
**Context**
- Is CLAUDE.md short, specific, and current? Does it state how to build, test, and verify?
- Is rarely needed detail moved into skills (progressive disclosure) instead of always-loaded context?

**Loop**
- Is there a machine-checkable definition of done (tests, build, lint)? Is it enforced, e.g. by a Stop hook or `/goal`?
- For multi-session work: is there a handoff file plus frequent commits?
- Are permissions scoped (allowlist, sandbox, or auto mode) rather than all-or-nothing?

**Graph**
- Are subagents used only where isolation or parallelism actually helps?
- Is evaluation separated from generation for quality-critical output?

**Remove**
- Are there instructions that compensate for limits older models had (over-detailed step lists, repeated warnings, redundant tools)? Flag them as candidates to delete and re-test.

## 3. Report
Output a table: `area | finding | recommendation | effort (S/M/L)`, ordered by impact. Then list the top 3 changes as concrete diffs or file snippets. Do not edit files unless the user asks.

For the latest guidance, prefer https://code.claude.com/docs/en/best-practices and https://www.anthropic.com/engineering; if web access is available, check them for changes since this skill was written.
