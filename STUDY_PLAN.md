# 8주 심화 학습 계획

- 분량: 주 5~7시간. 매주 이 레포에 산출물을 하나 이상 커밋합니다.
- 원칙: **Anthropic 공식 자료를 먼저 읽고**, 외부 자료는 비교용으로만 봅니다. 링크는 [docs/resources.md](docs/resources.md)에 있습니다.
- 매주 루틴:
  1. 공식 글 정독
  2. `docs/0N-*.md`에 요약하고 "내 프로젝트에 적용할 점" 정리
  3. 템플릿, 스킬, 훅 중 하나 만들기
  4. 실제 프로젝트에 적용해 보기
  5. [docs/changelog.md](docs/changelog.md)에 기록

## Week 1 — 에이전트 기초와 멘탈 모델
- [ ] Building effective agents: workflow와 agent의 차이, 5가지 워크플로 패턴
- [ ] Claude Code docs: How Claude Code works, Best practices
- [ ] Agent SDK: How the agent loop works
- 산출물: `docs/01-foundations.md`, `docs/glossary.md` 보강

## Week 2 — 컨텍스트 엔지니어링과 메모리
- [ ] Effective context engineering for AI agents
- [ ] The components of agent memory
- [ ] Docs: memory (CLAUDE.md, auto memory), prompt caching, context editing, compaction, memory tool
- 산출물: `templates/CLAUDE.md.template` 개선, `docs/02-context.md`

## Week 3 — 도구 설계, Skills, MCP
- [ ] Writing effective tools for agents — with agents
- [ ] Equipping agents for the real world with Agent Skills
- [ ] Code execution with MCP, Advanced tool use
- [ ] Docs: skills, mcp · `anthropics/skills` 레포 예제 읽기
- 산출물: `skills/` 스킬 1~2개 추가 또는 개선, `docs/03-tools-skills.md`

## Week 4 — 하네스 엔지니어링 핵심
- [ ] Effective harnesses for long-running agents: initializer agent, `claude-progress.txt`, feature list
- [ ] Harness design for long-running application development: planner, generator, evaluator 구조와 컨텍스트 리셋
- [ ] Harnessing Claude's intelligence: 3 patterns (모델에 기대기, 하네스 덜어내기, 경계 설정)
- 산출물: `templates/claude-progress.md`, initializer와 coding agent 프롬프트, `docs/04-harness.md`

## Week 5 — 루프 엔지니어링: hooks, 권한, 자율 실행
- [ ] Docs: hooks guide와 reference, scheduled tasks(`/loop`), `/goal`, routines
- [ ] Claude Code auto mode, Sandboxing, How we contain Claude
- 산출물: `templates/hooks/` 확장(예: Stop 훅으로 테스트 강제), `templates/settings.json`, `docs/05-loop.md`

## Week 6 — 그래프 엔지니어링: 멀티 에이전트
- [ ] How we built our multi-agent research system
- [ ] Building multi-agent systems: when and how to use them
- [ ] Building a C compiler with a team of parallel Claudes
- [ ] Docs: sub-agents, agents, agent teams, dynamic workflows
- [ ] 비교용: Graph engineering for AI agents (TDS), LangGraph
- 산출물: `agents/` 보강(generator 추가), `docs/06-graph.md`, [decision-guide](docs/decision-guide.md) 업데이트

## Week 7 — 평가(Evals)와 관측
- [ ] Demystifying evals for AI agents
- [ ] Quantifying infrastructure noise in agentic coding evals
- [ ] Designing AI-resistant technical evaluations
- [ ] Docs: plugin evals(`claude plugin eval`), SDK observability, cost tracking
- 산출물: `evals/`에 이 플러그인의 eval 스위트, `docs/07-evals.md`

## Week 8 — Agent SDK로 하네스 직접 구현하기
- [ ] Docs: Agent SDK overview, configuration, hooks, permissions, subagents, hosting, secure deployment
- [ ] Scaling Managed Agents: decoupling the brain from the hands
- [ ] `anthropics/claude-agent-sdk-python`, `anthropics/claude-cookbooks`
- 산출물: `examples/sdk-harness/` (planner → generator → evaluator 루프 + 진행 파일 핸드오프), `docs/08-sdk.md`

## 이후: 최신화 루틴
- 매월 한 번 anthropic.com/engineering과 code.claude.com/docs 변경 사항을 확인하고 `docs/resources.md`와 `docs/changelog.md`를 갱신합니다.
- 새 모델이 나오면 `harness-review`를 돌려 "이제 하네스에서 덜어낼 것"을 점검합니다.
