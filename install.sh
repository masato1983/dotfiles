#!/bin/bash
set -e
set -o pipefail

# このスクリプトは、dotfiles のインストールと設定を行います。

####################################################################################################
# リポジトリをダウンロードします。
####################################################################################################

if [ ! -d ~/.dotfiles ]; then
    gh repo clone glideartsstudio-personal/furuta-dotfiles ~/.dotfiles
else
    echo "Error: Directory ~/.dotfiles already exists."
fi

####################################################################################################
# シンボリックリンクを作成します。
####################################################################################################

# git (XDG: ~/.config/git/{config,ignore}, GIT_CONFIG_GLOBAL は .zshenv で設定)
if [ ! -d ~/.config/git ]; then
    mkdir -p ~/.config/git
fi

if [ ! -e ~/.config/git/config ]; then
    ln -s ~/.dotfiles/git/config ~/.config/git/config
else
    echo "Error: File ~/.config/git/config already exists."
fi

if [ ! -e ~/.config/git/ignore ]; then
    ln -s ~/.dotfiles/git/ignore ~/.config/git/ignore
else
    echo "Error: File ~/.config/git/ignore already exists."
fi

if [ ! -f ~/Glide/.gitignore ]; then
    ln -s ~/.dotfiles/git/glide/.gitconfig ~/Glide/.gitconfig
else
    echo "Error: File ~/Glide/.gitconfig already exists."
fi

# zsh - .zshenv
if [ ! -f ~/.zshenv ]; then
    ln -s ~/.dotfiles/zsh/.zshenv ~/.zshenv
else
    echo "Error: File ~/.zshenv already exists."
fi

# zsh - ZDOTDIR
if [ ! -d ~/.config ]; then
    mkdir -p ~/.config
fi

if [ ! -e ~/.config/zsh ]; then
    ln -s ~/.dotfiles/zsh ~/.config/zsh
elif [ -d ~/.config/zsh ] && [ ! -L ~/.config/zsh ] && [ ! -e ~/.config/zsh/.zshenv ] && [ ! -L ~/.config/zsh/.zshenv ]; then
    # Child shells inherit ZDOTDIR and look here instead of ~/.zshenv.
    ln -s ~/.dotfiles/zsh/.zshenv ~/.config/zsh/.zshenv
else
    echo "Error: File or directory ~/.config/zsh already exists."
fi

# bat
if [ ! -d ~/.config/bat ]; then
    ln -s ~/.dotfiles/bat ~/.config/bat
    bat cache --build
else
    echo "Error: Directory ~/.config/bat already exists."
fi

# tmux
if [ ! -d ~/.config/tmux ]; then
    ln -s ~/.dotfiles/tmux/config ~/.config/tmux
    tmux new -s "$(pwd | sed 's/.*\///g')"
    tmux source-file ~/.tmux.conf
else
    echo "Error: Directory ~/.config/tmux already exists."
fi

# .tmux.conf
if [ ! -f ~/.tmux.conf ]; then
    ln -s ~/.dotfiles/tmux/.tmux.conf ~/.tmux.conf
else
    echo "Error: File ~/.tmux.conf already exists."
fi

# sesh
# `~/.dotfiles/sesh/sesh.toml` は `.gitignore` で除外されているため、
# 初回セットアップ時は `sesh.toml.example` をコピーして作成してください。
if [ ! -d ~/.config/sesh ]; then
    if [ ! -f ~/.dotfiles/sesh/sesh.toml ]; then
        cp ~/.dotfiles/sesh/sesh.toml.example ~/.dotfiles/sesh/sesh.toml
        echo "Info: Created ~/.dotfiles/sesh/sesh.toml from sesh.toml.example. Please edit it as needed."
    fi
    ln -s ~/.dotfiles/sesh ~/.config/sesh
else
    echo "Error: Directory ~/.config/sesh already exists."
fi

# nvim
if [ ! -d ~/.config/nvim ]; then
    ln -s ~/.dotfiles/nvim ~/.config/nvim
else
    echo "Error: Directory ~/.config/nvim already exists."
fi

# lazygit
if [ ! -e ~/.config/lazygit ]; then
    ln -s ~/.dotfiles/lazygit ~/.config/lazygit
else
    echo "Error: File or directory ~/.config/lazygit already exists."
fi

# nvm
if [ ! -f ~/.nvm/default-packages ]; then
    ln -s ~/.dotfiles/nvm/default-packages ~/.nvm/default-packages
else
    echo "Error: File ~/.nvm/default-packages already exists."
fi

# Brewfile
if [ ! -f ~/Brewfile ]; then
    ln -s ~/.dotfiles/homebrew/Brewfile ~/Brewfile
else
    echo "Error: File ~/Brewfile already exists."
fi

# Brewfile.lock.json
if [ ! -f ~/Brewfile.lock.json ]; then
    ln -s ~/.dotfiles/homebrew/Brewfile.lock.json ~/Brewfile.lock.json
else
    echo "Error: File ~/Brewfile.lock.json already exists."
fi

# Neovim Executable Paths: Darwin for VSCode
if [ "$HOMEBREW_PREFIX" = "/usr/local" ]; then
    sudo ln -s "$(which nvim)" /opt/homebrew/bin/nvim
fi

# Shellchck Executable Paths: for VSCode
if [ "$HOMEBREW_PREFIX" = "/usr/local" ]; then
    sudo ln -s "$(which shellcheck)" /opt/homebrew/bin/shellcheck
fi

# .fdignore
if [ ! -f ~/.fdignore ]; then
    ln -s ~/.dotfiles/fd/.fdignore ~/.fdignore
else
    echo "Error: File ~/.fdignore already exists."
fi

# .rgignore
if [ ! -f ~/.rgignore ]; then
    ln -s ~/.dotfiles/ripgrep/.rgignore ~/.rgignore
else
    echo "Error: File ~/.rgignore already exists."
fi

# VSCode - settings.json
if [ ! -f ~/Library/Application\ Support/Code/User/settings.json ]; then
    ln -s ~/.dotfiles/vscode/settings.json ~/Library/Application\ Support/Code/User/settings.json
else
    echo "Error: File ~/Library/Application\ Support/Code/User/settings.json already exists."
fi

# VSCode - keybindings.json
if [ ! -f ~/Library/Application\ Support/Code/User/keybindings.json ]; then
    ln -s ~/.dotfiles/vscode/keybindings.json ~/Library/Application\ Support/Code/User/keybindings.json
else
    echo "Error: File ~/Library/Application\ Support/Code/User/keybindings.json already exists."
fi

# VSCode - tasks.json
if [ ! -f ~/Library/Application\ Support/Code/User/tasks.json ]; then
    ln -s ~/.dotfiles/vscode/tasks.json ~/Library/Application\ Support/Code/User/tasks.json
else
    echo "Error: File ~/Library/Application\ Support/Code/User/tasks.json already exists."
fi

# VSCode - snippets
if [ ! -d ~/Library/Application\ Support/Code/User/snippets ]; then
    ln -s ~/.dotfiles/vscode/snippets ~/Library/Application\ Support/Code/User/snippets
else
    echo "Error: Directory ~/Library/Application\ Support/Code/User/snippets already exists."
fi

####################################################################################################
# Homebrew のパッケージをインストールします。
# brew コマンドに関しては、以下の URL を参照してください。
# https://github.com/glideartsstudio-documents/frontend-dev/blob/main/docs/global/homebrew.md#bundle
####################################################################################################

$()$(
    sh
    brew cp Brewfile Brewfile.bak
)$()

$()$(
    sh
    brew bundle install
)$()

$()$(
    sh
    brew bundle cleanup
)$()

####################################################################################################
# oh-my-zsh プラグインのインストールと設定を行います。
####################################################################################################
