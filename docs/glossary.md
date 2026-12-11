# 용어집

| 용어 | 정의 | Claude 생태계에서 쓰는 도구 |
|---|---|---|
| **Agent** | 도구를 반복 호출하며 스스로 진행하는 LLM. Anthropic의 정의는 "LLMs autonomously using tools in a loop"입니다. | Claude Code, Agent SDK |
| **Workflow** | 미리 정해진 코드 경로로 LLM 호출을 이어 붙인 구조입니다. 예: prompt chaining, routing, parallelization, orchestrator-workers, evaluator-optimizer | Agent SDK, 스크립트 |
| **Prompt engineering** | 한 번의 호출에 들어갈 지시문을 잘 쓰는 일입니다. | 시스템 프롬프트, CLAUDE.md |
| **Context engineering** | 제한된 컨텍스트 창에 **무엇을 언제 넣을지** 고르는 일입니다. 필요한 정보를 필요한 시점에(just-in-time) 최소한으로 넣는 것이 원칙입니다. | CLAUDE.md, skills(점진적 공개), compaction, memory, subagents |
| **Harness engineering** | 모델을 감싸는 루프, 도구, 컨텍스트 관리, 가드레일을 설계하는 일입니다. 모델이 좋아지면 무엇을 **덜어낼지**도 함께 판단합니다. | hooks, settings, permissions, progress 파일, planner/generator/evaluator |
| **Loop engineering** | 에이전트 하나의 "반복 → 검증 → 종료" 사이클을 설계하는 일입니다. 종료 조건, 검증 신호, 재시도 정책을 정합니다. | `/loop`, `/goal`, Stop 훅, 테스트 |
| **Graph engineering** | 여러 루프(에이전트)가 서로 일을 넘기는 제어 흐름을 코드로 명시하는 일입니다. 2026년 7월부터 널리 쓰인 용어입니다. | subagents, agent teams, dynamic workflows, LangGraph |
| **Context reset / handoff** | 컨텍스트를 비우고 새 에이전트를 띄우면서 구조화된 인계 파일로 상태를 넘기는 방식입니다. | `claude-progress.md` + git log |
| **Evaluator 분리** | 작업자와 평가자를 별도 에이전트로 나누는 방식입니다. 에이전트는 자기 작업을 후하게 평가하는 경향이 있어서, 평가자를 따로 두고 회의적으로 튜닝하는 편이 쉽습니다. | `agents/evaluator.md` |
| **Progressive disclosure** | 메타데이터만 먼저 보여 주고, 필요할 때 본문을 불러오는 방식입니다. | Skills |
