# claude-harness-engineering

Claude 프로젝트를 최신 방식으로 진행하기 위한 **하네스·루프·그래프 엔지니어링 학습 노트 + 재사용 키트**입니다.
Anthropic 공식 자료를 우선으로 정리했고, 다른 레포에서는 Claude Code 플러그인(`harness-kit`)으로 설치하거나 템플릿을 복사해서 쓸 수 있습니다.

> 하네스(harness) = 모델을 감싸는 루프 · 도구 · 컨텍스트 관리 · 가드레일.
> 모델이 좋아질수록 하네스에서 **무엇을 덜어낼지** 다시 따져 보는 것까지 포함합니다.

## 개요 / Overview

### 8주 학습 로드맵 / 8-week roadmap
Anthropic 공식 자료를 먼저 읽고, 외부 자료는 비교용으로만 씁니다. 자세한 내용은 [`STUDY_PLAN.md`](STUDY_PLAN.md)와 [`docs/resources.md`](docs/resources.md)에 있습니다.
Read Anthropic's official material first and use outside sources only for comparison.

| 주 | 주제 (Topic) | 핵심 공식 자료 |
|---|---|---|
| 1 | 에이전트 기초 (Agent foundations) | Building effective agents · Claude Code Best practices |
| 2 | 컨텍스트 엔지니어링·메모리 (Context engineering & memory) | Effective context engineering · The components of agent memory |
| 3 | 도구·스킬·MCP (Tools, Skills, MCP) | Writing effective tools · Agent Skills · Code execution with MCP |
| 4 | **하네스 엔지니어링 (Harness engineering)** | Effective harnesses for long-running agents · Harness design for long-running apps · 3 patterns |
| 5 | **루프 엔지니어링 (Loop engineering)** | Hooks · `/loop` · `/goal` · auto mode · sandboxing |
| 6 | **그래프 엔지니어링 (Graph engineering)** | Multi-agent research system · C compiler with parallel Claudes · subagents / agent teams |
| 7 | 평가 (Evals) | Demystifying evals for AI agents · `claude plugin eval` |
| 8 | Agent SDK로 직접 구현 (Build with the Agent SDK) | Agent SDK docs · Scaling Managed Agents |

### 핵심 개념 / Core ideas
- 🇰🇷 하네스는 모델을 감싸는 루프, 도구, 컨텍스트 관리, 가드레일 전체를 말합니다. 모델이 좋아지면 **무엇을 덜어낼지** 다시 따져 보는 것도 하네스 엔지니어링에 포함됩니다.
- 🇺🇸 A harness is the scaffolding around a model: the loop, tools, context management, and guardrails. Harness engineering also means asking what you can *take out* as models improve.
- 🇰🇷 루프 엔지니어링은 에이전트 하나가 "반복 → 검증 → 종료"하는 사이클을 설계하는 일입니다. 그래프 엔지니어링은 여러 루프가 서로 일을 넘기는 흐름을 코드로 명시하는 일입니다. 대부분은 루프 하나로 충분합니다.
- 🇺🇸 Loop engineering designs one agent's repeat-check-stop cycle. Graph engineering makes the hand-offs between several loops explicit in code. Most jobs need only a single loop.

### Key terms
| English term | 한국어 | Definition |
|---|---|---|
| harness | 하네스 | The loop, tools, context and guardrails wrapped around a model |
| context reset | 컨텍스트 리셋 | Clearing the context window and resuming from a structured handoff |
| handoff file | 인계 파일 | A progress file that lets a fresh session pick up where the last one stopped |
| evaluator separation | 평가자 분리 | Using a separate, skeptical agent to judge work instead of self-review |
| progressive disclosure | 점진적 공개 | Loading only metadata first and the full content when needed (Skills) |

## 학습 시작하기 / How to study
VS Code에서 이 폴더를 열고 터미널에서 `claude`를 실행합니다. 세션이 시작되면 현재 진도와 다음 명령어가 한 줄로 표시됩니다.
```text
📍 진도 1/27 · Week 1 에이전트 기초와 멘탈 모델 (1/3) · 다음: Claude Code docs → /study
```
- `/study`: 다음 학습 항목을 진행합니다. 공식 자료 요약(한국어와 영어), 노트 작성, 체크박스 표시까지 합니다.
- `/study 3`: 특정 주차의 다음 항목을 진행합니다.

## 구성

| 경로 | 내용 |
|---|---|
| [`STUDY_PLAN.md`](STUDY_PLAN.md) | 8주 심화 학습 계획과 진행 체크리스트 |
| [`docs/resources.md`](docs/resources.md) | 공식 자료 링크 모음 (Anthropic 우선) |
| [`docs/glossary.md`](docs/glossary.md) | harness / loop / graph / context 엔지니어링 용어 |
| [`docs/decision-guide.md`](docs/decision-guide.md) | 프롬프트, 루프, 그래프 중 무엇을 쓸지 판단하는 체크리스트 |
| `docs/0N-*.md` | 주차별 학습 노트 (학습하면서 채움) |
| `skills/` | `progress-handoff`, `harness-review` 스킬 |
| `agents/` | `planner`, `evaluator` 서브에이전트 (생성자와 평가자를 분리하는 패턴) |
| `hooks/` | SessionStart 훅: `claude-progress.md`와 최근 커밋을 컨텍스트에 주입 |
| `templates/` | `CLAUDE.md`, `claude-progress.md`, `settings.json`, 선택형 훅 |
| `examples/sdk-harness/` | Agent SDK로 만드는 미니 하네스 (8주차) |
| `.claude/` | 이 레포 전용 설정: 세션 시작 시 진도를 표시하는 훅, `/study` 스킬 |

## 다른 레포에서 쓰는 법

### A. 플러그인으로 설치 (권장)
Claude Code 세션에서 다음을 실행합니다.
```text
/plugin marketplace add seenbeomlee/claude-harness-engineering
/plugin install harness-kit@seenbeomlee-harness
```
설치하면 이런 기능을 쓸 수 있습니다.
- `/harness-kit:progress-handoff`: 세션을 마칠 때 `claude-progress.md`를 갱신합니다.
- `/harness-kit:harness-review`: 현재 프로젝트의 하네스 설정을 최신 권장사항과 비교해 점검합니다.
- 서브에이전트 `harness-kit:planner`, `harness-kit:evaluator`
- 세션을 시작하면 `claude-progress.md`가 있을 때 자동으로 컨텍스트에 불러옵니다.

팀 레포 전체에 등록하려면 해당 레포에서 `claude plugin marketplace add seenbeomlee/claude-harness-engineering --scope project`를 실행한 뒤, 생성된 `.claude/settings.json`을 커밋합니다.

### B. 템플릿 복사
```bash
cp templates/CLAUDE.md.template  <your-repo>/CLAUDE.md
cp templates/claude-progress.md  <your-repo>/claude-progress.md
cp templates/settings.json       <your-repo>/.claude/settings.json
```

## 로컬에서 개발하기
```bash
claude plugin validate .          # 매니페스트와 frontmatter 검증
claude --plugin-dir .             # 설치하지 않고 이 세션에서만 로드
```

## License
MIT
