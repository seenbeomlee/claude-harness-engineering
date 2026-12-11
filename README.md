# claude-harness-engineering

Claude 프로젝트를 최신 방식으로 진행하기 위한 **하네스·루프·그래프 엔지니어링 학습 노트 + 재사용 키트**입니다.
Anthropic 공식 자료를 우선으로 정리했고, 다른 레포에서는 Claude Code 플러그인(`harness-kit`)으로 설치하거나 템플릿을 복사해서 쓸 수 있습니다.

> 하네스(harness) = 모델을 감싸는 루프 · 도구 · 컨텍스트 관리 · 가드레일.
> 모델이 좋아질수록 하네스에서 **무엇을 덜어낼지** 다시 따져 보는 것까지 포함합니다.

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
