#!/bin/sh


DIR=$(dirname "$(realpath "$0")")
ln -sfv ${DIR}/config/nvim/init.lua ~/.config/nvim/init.lua
ln -sfv ${DIR}/config/nvim/.luarc.json ~/.config/nvim/.luarc.json
ln -sfv ${DIR}/.tmux.conf ~/.tmux.conf
ln -sfv ${DIR}/.ideavimrc ~/.ideavimrc
ln -sfv ${DIR}/.gitconfig ~/.gitconfig
ln -sfv ${DIR}/.tigrc ~/.tigrc
ln -sfv ${DIR}/.zshrc ~/.zshrc
ln -sfv ${DIR}/config/sqlite3/.sqliterc ~/.sqliterc

mkdir -p ~/.config/zabrze
ln -sfv ${DIR}/config/zabrze/config.toml ~/.config/zabrze/config.toml

mkdir -p ~/.config/wezterm
ln -sfv ${DIR}/config/wezterm/wezterm.lua ~/.config/wezterm/wezterm.lua

if [ "$(uname)" = "Darwin" ]; then
    mkdir -p ~/.config/ghostty
    ln -sfv ${DIR}/config/ghostty/config ~/.config/ghostty/config

    ln -sfv ${DIR}/config/vscode/settings.json ~/Library/Application\ Support/Code/User/settings.json
    ln -sfv ${DIR}/config/vscode/keybindings.json ~/Library/Application\ Support/Code/User/keybindings.json
else
    mkdir -p ~/.config/Code/User
    ln -sfv ${DIR}/config/vscode/settings.json ~/.config/Code/User/settings.json
    ln -sfv ${DIR}/config/vscode/keybindings.json ~/.config/Code/User/keybindings.json

    # Debian/Ubuntu では fd が fdfind という名前で入るため
    ln -sfv "$(which fdfind)" ~/.local/bin/fd
fi

mkdir -p ~/.config/lazydocker
ln -sfv ${DIR}/config/lazydocker/config.yml ~/.config/lazydocker/config.yml

mkdir -p ~/.config/claude
ln -sfv ${DIR}/config/claude/settings.json ~/.claude/settings.json

mkdir -p ~/.config/gwq
ln -sfv ${DIR}/config/gwq/config.toml ~/.config/gwq/config.toml

mkdir -p ~/.config/aquaproj-aqua
ln -sfv ${DIR}/config/aqua/aqua.yaml ~/.config/aquaproj-aqua/aqua.yaml

mkdir -p ~/.config/mise
ln -sfv ${DIR}/config/mise/config.toml ~/.config/mise/config.toml

mkdir -p ~/.config/herdr
ln -sfv ${DIR}/config/herdr/config.toml ~/.config/herdr/config.toml
