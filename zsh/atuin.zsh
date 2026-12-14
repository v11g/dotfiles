# atuin on Ctrl+R (up arrow left as-is). Sourced from ~/.zshrc by install.sh.
# zsh-vi-mode resets keys on first prompt, so bind atuin after it when present
if (( ${+functions[zvm_init]} )); then
  zvm_after_init_commands+=('eval "$(atuin init zsh --disable-up-arrow)"')
else
  eval "$(atuin init zsh --disable-up-arrow)"
fi
