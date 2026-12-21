#!/usr/bin/env bash
# Run one job on a cheap model, then run your hidden check.
#
#   ./run.sh <project folder> "<check command>"
#   ./run.sh example/project "python3 $PWD/example/check/check.py"
#
# The project folder needs a SPEC.md. The check runs from inside the project
# folder after the model finishes, so give it a full path.
#
# Optional: MODEL=openrouter/mistralai/mistral-5-flash  MINUTES=15
set -uo pipefail

if [ $# -ne 2 ]; then
  sed -n '2,11p' "$0" | sed 's/^# \{0,1\}//'
  exit 2
fi

KIT="$(cd "$(dirname "$0")" && pwd)"
PROJECT="$(cd "$1" && pwd)" || exit 2
CHECK="$2"
MODEL="${MODEL:-openrouter/deepseek/deepseek-v4.1-flash-1214}"
MINUTES="${MINUTES:-10}"

[ -f "$PROJECT/SPEC.md" ] || { echo "No SPEC.md in $PROJECT"; exit 2; }
command -v pi >/dev/null || { echo "Pi isn't installed: npm install -g @earendil-works/pi-coding-agent"; exit 2; }
case "$CHECK" in
  *"$PROJECT"*) echo "Your check is inside the project folder, where the model can read it. Move it out first."; exit 2 ;;
esac

mkdir -p "$KIT/logs"
LOG="$KIT/logs/$(basename "$PROJECT")-$(date +%Y%m%d-%H%M%S).jsonl"

echo "Building with $MODEL (limit $MINUTES minutes)"
START=$(date +%s)
cd "$PROJECT" || exit 2
perl -e 'alarm shift; exec @ARGV' $((MINUTES * 60)) \
  pi -p --mode json --no-mcp --model "$MODEL" --thinking high --session "$LOG" \
  "$(cat "$KIT/prompts/2-build.md")" </dev/null >"$LOG.out" 2>&1
STATUS=$?
SECONDS_TAKEN=$(( $(date +%s) - START ))
[ $STATUS -eq 0 ] || echo "Pi stopped early (exit $STATUS). Details: $LOG.out"

python3 - "$LOG" "$SECONDS_TAKEN" <<'PY'
import json, os, sys
cost, last = 0.0, ""
if os.path.exists(sys.argv[1]):
    for line in open(sys.argv[1], encoding="utf-8"):
        try:
            message = json.loads(line).get("message") or {}
        except ValueError:
            continue
        if message.get("role") != "assistant":
            continue
        cost += ((message.get("usage") or {}).get("cost") or {}).get("total") or 0
        text = "".join(c.get("text", "") for c in message.get("content") or [] if c.get("type") == "text")
        last = text or last
print(f"\nWhat the model said:\n{last.strip() or '(nothing)'}\n\nCost: ${cost:.4f}   Time: {sys.argv[2]}s")
PY

echo; echo "Hidden check:"
if bash -c "$CHECK"; then echo "PASS"; else echo "FAIL"; exit 1; fi
