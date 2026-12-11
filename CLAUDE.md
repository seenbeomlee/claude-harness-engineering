# CLAUDE.md

이 레포는 하네스·루프·그래프 엔지니어링 학습 노트와 재사용 Claude Code 플러그인(`harness-kit`)을 함께 담고 있습니다.

## 언어 규칙 (Language rules)
- **문서(파일)는 한국어로 작성한다.** `docs/`, `STUDY_PLAN.md`, `README.md` 등 모든 노트가 대상이다. 파일명, 코드, 코드 주석, 플러그인 매니페스트는 영어로 쓴다.
- **콘솔에서 학습 내용을 설명할 때는 한국어와 영어를 함께 쓴다.** 영어 공부와 영어 용어 습득이 목적이다.
  - 핵심 설명은 한국어 단락 바로 뒤에 같은 내용을 영어 단락으로 붙인다. (🇰🇷 → 🇺🇸 순서)
  - 주요 용어는 처음 나올 때 `한국어(English term)` 형식으로 표기한다. 예: 컨텍스트 리셋(context reset), 점진적 공개(progressive disclosure)
  - 설명 끝에 **Key terms** 표를 붙인다. 열은 `English term | 한국어 | 한 줄 정의(영어)`로 하고, 3~6개 항목을 넣는다.
  - 공식 문서의 핵심 문장은 영어 원문으로 짧게 인용한다.
- 단순 작업 보고(커밋 완료, 파일 생성 등)는 한국어만 써도 된다.

## 학습 세션
- 세션을 시작하면 SessionStart 훅(`.claude/scripts/study-status.sh`)이 진도 한 줄과 다음 명령어를 표시한다. 진도는 `STUDY_PLAN.md` 체크박스로 계산한다.
- 학습은 `/study`(`.claude/skills/study/`)로 한 항목씩 진행한다. 사용자가 "다음", "이어서"라고 하면 `/study` 절차를 따른다.

## 작업 규칙
- 자료를 조사할 때는 Anthropic 공식 자료(anthropic.com/engineering, code.claude.com/docs, platform.claude.com/docs, github.com/anthropics)를 우선한다. 새 링크는 `docs/resources.md`에 날짜와 함께 추가한다.
- 주차별 노트는 `docs/0N-<topic>.md`에 둔다. 각 노트는 `요약 / 핵심 인용(영어 원문) / 내 프로젝트에 적용할 점 / Key terms` 구조로 쓴다.
- 변경 사항은 `docs/changelog.md`에 기록한다.
- 플러그인 파일(`.claude-plugin/`, `skills/`, `agents/`, `hooks/`)을 수정한 뒤에는 `claude plugin validate .`를 실행한다.
- 진행 상황은 `STUDY_PLAN.md` 체크박스에 반영한다.
