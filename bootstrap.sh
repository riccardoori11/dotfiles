#!/usr/bin/env bash
# Set up a fresh Fedora KDE machine. Safe to run again.
# Run as your normal user; it asks for sudo when needed.
set -euo pipefail

repo="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
warnings=()
step() { printf '\n==> %s\n' "$1"; }
list() { grep -vE '^[[:space:]]*(#|$)' "$repo/packages/$1.txt"; }

if [[ $EUID -eq 0 ]]; then
    echo "Run this as your normal user, not root." >&2
    exit 1
fi

step "RPM Fusion and packages"
fedora="$(rpm -E %fedora)"
sudo dnf install -y \
    "https://mirrors.rpmfusion.org/free/fedora/rpmfusion-free-release-$fedora.noarch.rpm" \
    "https://mirrors.rpmfusion.org/nonfree/fedora/rpmfusion-nonfree-release-$fedora.noarch.rpm"
mapfile -t packages < <(list dnf)
sudo dnf install -y --skip-unavailable "${packages[@]}"

step "Flatpak apps"
flatpak remote-add --user --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
mapfile -t apps < <(list flatpak)
flatpak install --user -y --noninteractive flathub "${apps[@]}" || warnings+=("Some Flatpak apps did not install")

step "mtxsave"
if [[ ! -x "$HOME/.local/bin/mtxsave" ]]; then
    tmp="$(mktemp -d)"
    asset="mtxsave-linux-$(uname -m).tar.gz"
    release="https://github.com/riccardoori11/mtxsave/releases/latest/download"
    curl -fsSL "$release/$asset" -o "$tmp/$asset"
    curl -fsSL "$release/SHA256SUMS" -o "$tmp/SHA256SUMS"
    (cd "$tmp" && sha256sum --check --ignore-missing SHA256SUMS)
    mkdir -p "$HOME/.local"
    tar -xzf "$tmp/$asset" -C "$HOME/.local"
    rm -r "$tmp"
fi

step "pc, which the tmux status bar uses"
if [[ ! -x "$HOME/.local/bin/pc" ]]; then
    # Keep this folder: "pc update" builds from it.
    pc="$HOME/tools"
    { [[ -d "$pc/.git" ]] || git clone https://github.com/riccardoori11/pc.git "$pc"; } &&
        cmake -S "$pc" -B "$pc/build" &&
        cmake --build "$pc/build" --parallel "$(nproc)" &&
        cmake --install "$pc/build" --prefix "$HOME/.local" ||
        warnings+=("pc did not install: see https://github.com/riccardoori11/pc")
fi

step "Config files"
"$repo/install.sh"

step "Periodic mtxsave saves"
mkdir -p "$HOME/.config/systemd/user"
cp "$repo"/systemd/mtxsave-* "$HOME/.config/systemd/user/"
systemctl --user daemon-reload
systemctl --user enable --now mtxsave-autosave.timer mtxsave-save-on-shutdown.service

step "Neovim plugins and language servers"
nvim --headless "+Lazy! restore" +qa || warnings+=("Neovim plugins: open nvim and run :Lazy restore")
mapfile -t servers < <(list mason)
nvim --headless "+MasonInstall ${servers[*]}" +qa || warnings+=("Language servers: open nvim and run :Mason")

step "Keyboard layout and KDE settings"
sudo localectl set-keymap it
if [[ "${XDG_CURRENT_DESKTOP:-}" == *KDE* ]]; then
    "$repo/kde/apply.sh"
else
    warnings+=("KDE settings: log in to Plasma and run $repo/kde/apply.sh")
fi

step "Git"
if ! git config --global user.email >/dev/null; then
    read -rp "Git email: " email
    git config --global user.email "$email"
fi
if ! git config --global user.name >/dev/null; then
    read -rp "Git name: " name
    git config --global user.name "$name"
fi
gh auth status >/dev/null 2>&1 || gh auth login --git-protocol https
gh auth setup-git

printf '\nDone. Log out and back in to apply everything.\n'
for warning in "${warnings[@]}"; do echo "WARNING: $warning"; done
