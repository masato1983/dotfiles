export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
export ZDOTDIR="$XDG_CONFIG_HOME/zsh"
export GIT_CONFIG_GLOBAL="$XDG_CONFIG_HOME/git/config"

# 一致するファイルがない glob を、エラーで止めずに文字列のまま渡す（bash の既定と同じ）。
# Claude Code・Codex が引用符なしで渡した --include=*.php などで、コマンドが止まらないようにする。
setopt nonomatch
