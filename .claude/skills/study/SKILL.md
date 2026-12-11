---
name: study
description: Run the next step of the 8-week harness engineering study plan — read the official source, explain it bilingually, write the weekly note, and tick the checkbox in STUDY_PLAN.md. Use when the user types /study, says "다음 공부", "이어서 공부", or asks to continue the study plan.
argument-hint: "[week number | status | update]"
---

# /study — one study step

Arguments: `$ARGUMENTS`
- empty: the first unchecked `- [ ]` item in `STUDY_PLAN.md`
- a number (e.g. `3`): the first unchecked item in that week
- `status`: print the progress line (run `.claude/scripts/study-status.sh | jq -r .systemMessage`) plus a per-week done/total table, then stop
- `update`: monthly refresh — check anthropic.com/engineering and code.claude.com/docs for posts or pages newer than the "최종 확인일" in `docs/resources.md`, add them, update the date, log in `docs/changelog.md`, then stop

## Steps for one item
1. **Pick the item** from `STUDY_PLAN.md` and find its links in `docs/resources.md`. Tell the user in one line which item and week you are on.
2. **Read the source**: fetch the official page(s) with WebFetch. Anthropic sources come first; use outside sources only when the item says so. If a fetch fails, say so and use what you can verify — never fill gaps from memory as if it were the source.
3. **Explain in the console, bilingually** (follow the Language rules in `CLAUDE.md`):
   - 3–6 key points; each as a 🇰🇷 paragraph followed by the same point as a 🇺🇸 paragraph.
   - Mark terms as `한국어(English term)` on first use, and quote 1–3 short original English sentences from the source.
   - "내 프로젝트에 적용할 점 / How to apply it": 2–3 concrete actions for this repo or the user's other projects.
   - End with a **Key terms** table: `English term | 한국어 | Definition (English)`, 3–6 rows.
   - Finish with 1–2 quick check questions (in English, with the answer hidden under a "정답" line the user can ask for).
4. **Write the note** in Korean into `docs/0N-<topic>.md` under the existing headings (요약 / 핵심 인용 / 내 프로젝트에 적용할 점 / Key terms). Append; don't erase earlier items' notes. Add new key terms to `docs/glossary.md` if they're not there.
5. **Tick the box**: change that item's `- [ ]` to `- [x]` in `STUDY_PLAN.md`. If this completes the week, say what the week's 산출물 (deliverable) is and offer to build it next.
6. **Log** one line in `docs/changelog.md` under today's date.
7. **Close** with the new progress line from `.claude/scripts/study-status.sh | jq -r .systemMessage`, and suggest committing (`git add -A && git commit -m "study: <item>"`). Commit or push only if the user says so.

Keep each step to one item: depth over speed. If the user wants to go on, they run `/study` again.
