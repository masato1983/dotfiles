# [rbenv](https://github.com/rbenv/rbenv)
if command -v rbenv >/dev/null 2>&1; then
  eval "$(rbenv init - zsh)"
fi

# [zoxide](https://github.com/ajeetdsouza/zoxide)
if command -v zoxide >/dev/null 2>&1; then
  eval "$(zoxide init zsh)"
fi

# [fzf](https://github.com/junegunn/fzf)
[[ -f ~/.fzf.zsh ]] && source ~/.fzf.zsh

# Atuin
if command -v atuin >/dev/null 2>&1; then
  eval "$(atuin init zsh --disable-up-arrow)"
fi

# Docker CLI completions
if [[ -d /Users/masato/.docker/completions ]]; then
  fpath=(/Users/masato/.docker/completions $fpath)
  autoload -Uz compinit
  compinit
fi

# JJ completion
if command -v jj >/dev/null 2>&1; then
  source <(jj util completion zsh)
fi

# Added by Antigravity
export PATH="/Users/masato/.antigravity/antigravity/bin:$PATH"

# Safe-chain
[[ -r ~/.safe-chain/scripts/init-posix.sh ]] && source ~/.safe-chain/scripts/init-posix.sh
