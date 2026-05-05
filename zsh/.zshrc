# Load settings that must be available before antidote initializes plugins.
for file in ${ZDOTDIR:-$HOME}/init.d/*.zsh(N); do
  source "$file"
done
unset file

# Load antidote plugins from ${ZDOTDIR:-$HOME}/.zsh_plugins.txt.
source ${ZDOTDIR:-$HOME}/.antidote/antidote.zsh
antidote load

# Initialize the prompt system.
autoload -Uz promptinit && promptinit
prompt pure

# Load user shell settings after plugins.
for file in ${ZDOTDIR:-$HOME}/rc.d/*.zsh(N); do
  source "$file"
done
unset file
