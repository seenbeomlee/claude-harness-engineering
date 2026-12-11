#!/usr/bin/env bash
# SessionStart hook: show one-line study progress and the next command.
# systemMessage is shown to the user; additionalContext is given to Claude.
plan="${CLAUDE_PROJECT_DIR:-.}/STUDY_PLAN.md"
[ -f "$plan" ] || exit 0

awk '
  /^## Week [0-9]+/ { wk=$3; sub(/^## Week [0-9]+ — /, ""); title[wk]=$0 }
  /^- \[[ xX]\] / && wk {
    total++; wt[wk]++
    if ($0 ~ /^- \[[xX]\]/) { done++; wd[wk]++ }
    else if (!next_item) {
      next_wk=wk; item=$0
      sub(/^- \[ \] /, "", item); gsub(/[*`]/, "", item)
      head=item; sub(/:.*/, "", head)
      next_item = (length(head) >= 12) ? head : substr(item, 1, 45)
    }
  }
  END {
    if (!next_item) { printf "ALLDONE\t%d\t%d\n", done, total; exit }
    printf "%d\t%d\t%s\t%s\t%d\t%d\t%s\n", done, total, next_wk, title[next_wk], wd[next_wk]+0, wt[next_wk], next_item
  }
' "$plan" | {
  IFS=$'\t' read -r a b c d e f g
  if [ "$a" = "ALLDONE" ]; then
    msg="🎉 8주 과정 완료 ($b/$c) · 다음: 최신화 점검 → /harness-kit:harness-review 또는 /study update"
  else
    msg="📍 진도 $a/$b · Week $c $d ($e/$f) · 다음: $g → /study"
  fi
  jq -n --arg m "$msg" '{systemMessage: $m, hookSpecificOutput: {hookEventName: "SessionStart", additionalContext: ("Study status: " + $m)}}'
}
