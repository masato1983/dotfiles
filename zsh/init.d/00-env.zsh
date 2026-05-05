# nvm
export NVM_AUTO_USE=true
export NVM_LAZY_LOAD=true

# Preferred editor for local and remote sessions
if [[ -n $SSH_CONNECTION ]]; then
  export EDITOR='vim'
else
  export EDITOR='nvim'
fi
