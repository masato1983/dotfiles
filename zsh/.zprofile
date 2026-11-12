# sh の動作は .profile を読む間だけにする。emulate zsh で戻すと、.zshenv の setopt も既定値に戻る。
emulate sh -c 'source ~/.profile'

eval "$(/usr/local/bin/brew shellenv)"

# Load SSH keys saved in the macOS Keychain into ssh-agent.
/usr/bin/ssh-add --apple-load-keychain >/dev/null 2>&1
