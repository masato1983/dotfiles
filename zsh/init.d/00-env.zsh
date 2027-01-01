# nvm
export NVM_AUTO_USE=true
# zsh-nvm removes the Safe Chain functions when its lazy loader runs.
if [[ -r ~/.safe-chain/scripts/init-posix.sh ]]; then
  export NVM_LAZY_LOAD=false
else
  export NVM_LAZY_LOAD=true
fi

# Preferred editor for local and remote sessions
if [[ -n $SSH_CONNECTION ]]; then
  export EDITOR='vim'
else
  export EDITOR='nvim'
fi
