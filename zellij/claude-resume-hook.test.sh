#!/usr/bin/env bash
# Self-check for claude-resume-hook.sh. Run: bash claude-resume-hook.test.sh
set -u
hook="$(dirname "$(readlink -f "$0")")/claude-resume-hook.sh"
export CLAUDE_CONFIG_DIR="$(mktemp -d)"
trap 'kill "${pid:-}" 2>/dev/null; rm -rf "$CLAUDE_CONFIG_DIR"' EXIT
mkdir -p "$CLAUDE_CONFIG_DIR"/{projects/p,sessions}

A=aaaaaaaa-0000-4000-8000-000000000001
B=bbbbbbbb-0000-4000-8000-000000000002
C=cccccccc-0000-4000-8000-000000000003
touch "$CLAUDE_CONFIG_DIR/projects/p/$A.jsonl" "$CLAUDE_CONFIG_DIR/projects/p/$B.jsonl"

fail=0
check() { # name, command, expected
  local got; got="$(RESURRECT_COMMAND="$2" "$hook")"
  if [ "$got" = "$3" ]; then echo "ok   $1"; else echo "FAIL $1: got [$got] want [$3]"; fail=1; fi
}

check "other command untouched"  'vim -c "a  b" *'               'vim -c "a  b" *'
check "bare claude untouched"    "claude"                        "claude"
check "named resume untouched"   "claude --resume demen-WIP"     "claude --resume demen-WIP"
check "session id becomes resume" "claude --session-id $A"       "claude --resume $A"
check "resume id kept"           "claude --resume $A"            "claude --resume $A"
check "skip-permissions kept"    "claude --session-id $A --dangerously-skip-permissions" "claude --resume $A --dangerously-skip-permissions"
check "prompt not sent again"    "claude --session-id $A /foo resume" "claude --resume $A"
check "chat never used"          "claude --session-id $C"        "claude"

# A live claude started as A has moved to B (/clear or /resume inside the chat).
python3 -c 'import time; time.sleep(30)' claude --session-id "$A" & pid=$!
sleep 0.3
echo "{\"pid\":$pid,\"sessionId\":\"$B\"}" > "$CLAUDE_CONFIG_DIR/sessions/$pid.json"
check "follows /clear"           "claude --session-id $A"        "claude --resume $B"
exit $fail
