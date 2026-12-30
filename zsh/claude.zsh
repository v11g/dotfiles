# Inside zellij, start new claude chats with a known id so the pane can be
# resumed later. Pairs with zellij/claude-resume-hook.sh.
claude() {
  # Only plain starts: no arguments, a /command prompt, or skip-permissions alone.
  if [[ -n $ZELLIJ && ( $# -eq 0 || ( $# -eq 1 && ( $1 == /* || $1 == --dangerously-skip-permissions ) ) ) ]]; then
    command claude --session-id "$(</proc/sys/kernel/random/uuid)" "$@"
  else
    command claude "$@"
  fi
}
