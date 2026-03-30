# pbcopy-osc52-zsh-plugin
# ----------------------------------------
# Copy stdin or files to local clipboard over SSH/tmux using OSC 52

pbcopy() {
  if [[ -t 0 ]]; then
    # Files passed as arguments
    base64 "$@" | tr -d '\n' | awk '{printf "\033]52;c;%s\a", $0}'
  else
    # Read from stdin
    base64 | tr -d '\n' | awk '{printf "\033]52;c;%s\a", $0}'
  fi
}

# Completion: behave exactly like `ls`
if command -v compdef >/dev/null 2>&1; then
  compdef pbcopy=ls
fi
