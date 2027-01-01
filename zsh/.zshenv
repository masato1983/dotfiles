export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
export ZDOTDIR="$XDG_CONFIG_HOME/zsh"
export GIT_CONFIG_GLOBAL="$XDG_CONFIG_HOME/git/config"

[[ -o interactive ]] && return 0

# Load nvm only on request. "nvm use" selects the project's .nvmrc.
if [[ -r ${NVM_DIR:-$HOME/.nvm}/nvm.sh ]]; then
  nvm() {
    unfunction nvm
    source "${NVM_DIR:-$HOME/.nvm}/nvm.sh" --no-use || return
    nvm "$@"
  }
fi

# Non-interactive zsh skips .zshrc. Keep the wrappers independent of PATH
# changes made by nvm without loading Safe Chain's other package managers.
if [[ -x $HOME/.safe-chain/bin/safe-chain ]]; then
  _glide_safe_chain() (
    unset PKG_EXECPATH
    "$HOME/.safe-chain/bin/safe-chain" "$@"
  )
  pnpm() { _glide_safe_chain pnpm "$@"; }
  npx() { _glide_safe_chain npx "$@"; }
  npm() {
    # nvm queries npm while switching Node.js versions.
    if [[ $# -eq 1 && ( $1 == -v || $1 == --version ) ]]; then
      command npm "$@"
    else
      _glide_safe_chain npm "$@"
    fi
  }
fi
