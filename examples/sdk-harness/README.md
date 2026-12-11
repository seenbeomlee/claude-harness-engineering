# sdk-harness (Week 8)

Claude Agent SDK(Python)로 만드는 미니 하네스입니다. 8주차에 구현합니다.

계획한 구조:
1. **planner**: 요청을 기능 목록(feature list)으로 확장합니다.
2. **generator**: 기능을 하나씩 구현하고 커밋한 뒤 `claude-progress.md`를 갱신합니다.
3. **evaluator**: 독립적으로 테스트하고 PASS/FAIL을 판정합니다. FAIL이면 generator로 되돌립니다.
4. 세션 사이에는 컨텍스트를 리셋하고 진행 파일로 인계합니다.

참고: https://code.claude.com/docs/en/agent-sdk/overview · https://www.anthropic.com/engineering/harness-design-long-running-apps
