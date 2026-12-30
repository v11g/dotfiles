#!/bin/sh
# zellij post_command_discovery_hook: save claude panes as `claude --resume <id>`
# so resurrecting a session reopens the same chat. Pairs with zsh/claude.zsh.
cmd=$RESURRECT_COMMAND
keep() { printf '%s\n' "$cmd"; exit 0; }

bin=${cmd%% *}
[ "${bin##*/}" = claude ] || keep
id=$(printf '%s\n' "$cmd" | sed -nE 's/.* (--session-id|--resume|-r)[ =]([0-9a-f]{8}(-[0-9a-f]{4}){3}-[0-9a-f]{12}).*/\2/p')
[ -n "$id" ] || keep

# /clear and /resume switch chats without changing the process arguments;
# claude records the current chat per pid.
dir=${CLAUDE_CONFIG_DIR:-$HOME/.claude}
for f in "$dir"/sessions/*.json; do
  pid=${f##*/}; pid=${pid%.json}
  [ -r "/proc/$pid/cmdline" ] || continue
  if tr '\0' ' ' <"/proc/$pid/cmdline" | grep -qF -- "$id"; then
    now=$(sed -nE 's/.*"sessionId": *"([0-9a-f-]{36})".*/\1/p' "$f" | head -n 1)
    id=${now:-$id}
    break
  fi
done

# shortcut: other flags and the first prompt are dropped, because zellij joins
# arguments with spaces and a kept prompt would be sent again on every reopen.
flags=
case "$cmd " in *" --dangerously-skip-permissions "*) flags=" --dangerously-skip-permissions" ;; esac

# A chat with no messages has no transcript, and --resume would fail on it.
set -- "$dir"/projects/*/"$id.jsonl"
if [ -e "$1" ]; then echo "$bin --resume $id$flags"; else echo "$bin$flags"; fi
