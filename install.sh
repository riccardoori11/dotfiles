#!/usr/bin/env bash
# Symlink these dotfiles into $HOME. Existing files are moved aside, not deleted.
set -euo pipefail

repo="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
backup="$HOME/.local/state/dotfiles-backup/$(date +%Y%m%d-%H%M%S)"

link() {
    local source="$repo/$1" target="$HOME/$2"
    if [[ "$(readlink -f "$target")" == "$source" ]]; then
        echo "ok      ~/$2"
        return
    fi
    if [[ -e "$target" || -L "$target" ]]; then
        mkdir -p "$backup/$(dirname "$2")"
        mv "$target" "$backup/$2"
        echo "backup  ~/$2 -> $backup/$2"
    fi
    mkdir -p "$(dirname "$target")"
    ln -s "$source" "$target"
    echo "linked  ~/$2"
}

link nvim                          .config/nvim
link tmux/tmux.conf                .config/tmux/tmux.conf
link tmux/tmux.conf                .config/mtxsave/tmux.conf
link bash/bashrc                   .bashrc
link bash/bash_profile             .bash_profile
link "konsole/Profile 1.profile"   ".local/share/konsole/Profile 1.profile"
link konsole/BlueOnBlack.colorscheme .local/share/konsole/BlueOnBlack.colorscheme
link kde/xdg-terminals.list         .config/xdg-terminals.list
link claude/keybindings.json        .claude/keybindings.json

# Claude Code rewrites this file, so copy it once instead of linking.
copy_once() {
    if [[ -e "$HOME/$2" ]]; then
        echo "kept    ~/$2"
        return
    fi
    mkdir -p "$(dirname "$HOME/$2")"
    cp "$repo/$1" "$HOME/$2"
    echo "copied  ~/$2"
}

copy_once claude/settings.json .claude/settings.json
