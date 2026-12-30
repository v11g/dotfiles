#!/usr/bin/env bash
# Self-check for zz, with fake zellij/alacritty/power off. Run: bash zz.test.sh
set -u
zz="$(dirname "$(readlink -f "$0")")/zz"
export HOME="$(mktemp -d)"
trap 'rm -rf "$HOME"' EXIT
bin="$HOME/.local/bin" state="$HOME/.local/state/zz"
boot=$(cat /proc/sys/kernel/random/boot_id)
mkdir -p "$bin" "$state"
cat > "$bin/zellij" <<'FAKE'
#!/bin/sh
case "$*" in
  list-sessions*) printf 'one [Created 1h ago] \nbackground [Created 1h ago] \ntwo [Created 1h ago] \ndead [Created 1h ago] (EXITED - attach to resurrect)\n' ;;
  *list-clients) echo CLIENT_ID
    case "$2" in one | two) [ -e "$HOME/closed" ] || echo 1 ;; esac ;;
esac
FAKE
printf '#!/bin/sh\necho "$@" >>"$HOME/opened"\n' > "$bin/alacritty"
printf '#!/bin/sh\necho "$@" >"$HOME/power"; cat "$HOME"/.local/state/zz/* >"$HOME/saved-at-power"\n' > "$bin/gnome-session-quit"
chmod +x "$bin"/*

fail=0
check() { # name, got, expected
  if [ "$2" = "$3" ]; then echo "ok   $1"; else echo "FAIL $1: got [$2] want [$3]"; fail=1; fi
}

check "no list yet" "$("$zz")" "zz: no list from before the last reboot yet"
"$zz" save
check "save keeps only open windows" "$(sort "$state/$boot" | paste -sd" ")" "one two"
touch "$HOME/closed"; "$zz" save
check "no windows keeps last list" "$(sort "$state/$boot" | paste -sd" ")" "one two"
rm "$HOME/closed" "$state/$boot"

"$zz" off >/dev/null
check "off asks to power off" "$(cat "$HOME/power" 2>/dev/null)" "--power-off"
check "off saves first" "$(sort "$HOME/saved-at-power" 2>/dev/null | paste -sd" ")" "one two"

printf 'one\nold-a\nold-b\n' > "$state/previous-boot"
"$zz" >/dev/null; sleep 0.5
check "opens last list, skips open ones" "$(sort "$HOME/opened" | paste -sd" ")" "-e zellij attach old-a -e zellij attach old-b"
exit $fail
