export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
export ZDOTDIR="$XDG_CONFIG_HOME/zsh"
export GIT_CONFIG_GLOBAL="$XDG_CONFIG_HOME/git/config"

# Codex runs commands in non-interactive zsh, which skips .zshrc.
if [[ ! -o interactive && -n ${CODEX_THREAD_ID:-} && -x $HOME/.safe-chain/bin/safe-chain ]]; then
  pnpm() (
    unset PKG_EXECPATH
    "$HOME/.safe-chain/bin/safe-chain" pnpm "$@"
  )
fi
