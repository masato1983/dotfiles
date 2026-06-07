emulate sh
source ~/.profile
emulate zsh

eval "$(/usr/local/bin/brew shellenv)"

# Load SSH keys saved in the macOS Keychain into ssh-agent.
/usr/bin/ssh-add --apple-load-keychain >/dev/null 2>&1
