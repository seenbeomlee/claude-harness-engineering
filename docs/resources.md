# 자료 모음

최종 확인일: 2026-12-11. ★ 표시는 반드시 읽을 자료입니다.

## 1. Anthropic Engineering 블로그 (anthropic.com/engineering)
| 날짜 | 제목 | 주차 |
|---|---|---|
| 2024-12 | ★ [Building effective agents](https://www.anthropic.com/engineering/building-effective-agents) | 1 |
| 2025-06 | ★ [How we built our multi-agent research system](https://www.anthropic.com/engineering/multi-agent-research-system) | 6 |
| 2025-09 | ★ [Writing effective tools for agents — with agents](https://www.anthropic.com/engineering/writing-tools-for-agents) | 3 |
| 2025-09 | ★ [Effective context engineering for AI agents](https://www.anthropic.com/engineering/effective-context-engineering-for-ai-agents) | 2 |
| 2025-10 | ★ [Equipping agents for the real world with Agent Skills](https://www.anthropic.com/engineering/equipping-agents-for-the-real-world-with-agent-skills) | 3 |
| 2025-10 | [Beyond permission prompts: Claude Code sandboxing](https://www.anthropic.com/engineering/claude-code-sandboxing) | 5 |
| 2025-11 | [Code execution with MCP](https://www.anthropic.com/engineering/code-execution-with-mcp) | 3 |
| 2025-11 | [Introducing advanced tool use](https://www.anthropic.com/engineering/advanced-tool-use) | 3 |
| 2025-11 | ★ [Effective harnesses for long-running agents](https://www.anthropic.com/engineering/effective-harnesses-for-long-running-agents) | 4 |
| 2026-01 | ★ [Demystifying evals for AI agents](https://www.anthropic.com/engineering/demystifying-evals-for-ai-agents) | 7 |
| 2026-01 | [Designing AI-resistant technical evaluations](https://www.anthropic.com/engineering/AI-resistant-technical-evaluations) | 7 |
| 2026-02 | [Quantifying infrastructure noise in agentic coding evals](https://www.anthropic.com/engineering/infrastructure-noise) | 7 |
| 2026-02 | [Building a C compiler with a team of parallel Claudes](https://www.anthropic.com/engineering/building-c-compiler) | 6 |
| 2026-03 | ★ [Harness design for long-running application development](https://www.anthropic.com/engineering/harness-design-long-running-apps) | 4 |
| 2026-03 | [How we built Claude Code auto mode](https://www.anthropic.com/engineering/claude-code-auto-mode) | 5 |
| 2026-04 | [Scaling Managed Agents: decoupling the brain from the hands](https://www.anthropic.com/engineering/managed-agents) | 8 |
| 2026-05 | [How we contain Claude across products](https://www.anthropic.com/engineering/how-we-contain-claude) | 5 |
| 2026-11 | ★ [The components of agent memory](https://www.anthropic.com/engineering/components-of-agent-memory) | 2 |

## 2. claude.com 리소스
- ★ [Agent harness design: 3 patterns for harnessing Claude's intelligence](https://claude.com/resources/articles/harnessing-claudes-intelligence) (4주차)
- [Building multi-agent systems: when and how to use them](https://claude.com/resources/articles/building-multi-agent-systems-when-and-how-to-use-them) (6주차)

## 3. Claude Code 공식 문서 (code.claude.com/docs)
- 전체 목록: [llms.txt](https://code.claude.com/docs/llms.txt)
- 기초: [How Claude Code works](https://code.claude.com/docs/en/how-claude-code-works) · ★ [Best practices](https://code.claude.com/docs/en/best-practices) · [Memory (CLAUDE.md)](https://code.claude.com/docs/en/memory) · [.claude directory](https://code.claude.com/docs/en/claude-directory) · [Settings](https://code.claude.com/docs/en/settings)
- 루프: ★ [Hooks guide](https://code.claude.com/docs/en/hooks-guide) · [Hooks reference](https://code.claude.com/docs/en/hooks) · [Scheduled tasks (/loop)](https://code.claude.com/docs/en/scheduled-tasks) · [/goal](https://code.claude.com/docs/en/goal) · [Routines](https://code.claude.com/docs/en/routines)
- 그래프: ★ [Sub-agents](https://code.claude.com/docs/en/sub-agents) · [Run agents in parallel](https://code.claude.com/docs/en/agents) · [Agent teams](https://code.claude.com/docs/en/agent-teams) · [Dynamic workflows](https://code.claude.com/docs/en/workflows)
- 확장: [Skills](https://code.claude.com/docs/en/skills) · [MCP](https://code.claude.com/docs/en/mcp) · [Plugins](https://code.claude.com/docs/en/plugins/overview) · [Create a plugin](https://code.claude.com/docs/en/plugins/create) · [Plugin evals](https://code.claude.com/docs/en/plugin-evals)
- Agent SDK: ★ [Overview](https://code.claude.com/docs/en/agent-sdk/overview) · ★ [Agent loop](https://code.claude.com/docs/en/agent-sdk/agent-loop) · [Configuration](https://code.claude.com/docs/en/agent-sdk/configuration) · [Hooks](https://code.claude.com/docs/en/agent-sdk/hooks) · [Permissions](https://code.claude.com/docs/en/agent-sdk/permissions) · [Subagents](https://code.claude.com/docs/en/agent-sdk/subagents) · [Observability](https://code.claude.com/docs/en/agent-sdk/observability) · [Hosting](https://code.claude.com/docs/en/agent-sdk/hosting) · [Secure deployment](https://code.claude.com/docs/en/agent-sdk/secure-deployment)

## 4. Claude Platform 문서
- [Platform docs](https://platform.claude.com/docs): prompt caching, context editing, compaction, memory tool, tool use (2주차, 8주차)

## 5. Anthropic GitHub
- [anthropics/skills](https://github.com/anthropics/skills): 공식 스킬 예제
- [anthropics/claude-plugins-official](https://github.com/anthropics/claude-plugins-official): 공식 플러그인 예제 (`feature-dev`, `code-review` 등)
- [anthropics/claude-agent-sdk-python](https://github.com/anthropics/claude-agent-sdk-python)
- [anthropics/claude-cookbooks](https://github.com/anthropics/claude-cookbooks)

## 6. 외부 자료 (비교용)
- [Graph engineering for AI agents: from prompts and loops to workflows](https://towardsdatascience.com/graph-engineering-for-ai-agents-from-prompts-and-loops-to-workflows/) (TDS)
- [What is loop engineering?](https://www.ibm.com/think/topics/loop-engineering) (IBM)
- [3 years of graph engineering with LangGraph](https://www.langchain.com/blog/3-years-of-graph-engineering-with-langgraph) (LangChain)
- [Graph engineering guide](https://www.datacamp.com/tutorial/graph-engineering-guide) (DataCamp)
