My dotfiles

New computer

Start from Fedora KDE:

```bash
sudo dnf install -y git
git clone https://github.com/riccardoori11/dotfiles.git ~/dotfiles
~/dotfiles/bootstrap.sh
```

Then log out and back in.

These are my personal settings, so read the scripts before running them. For
example, `bootstrap.sh` sets an Italian keyboard layout.

Files 

| --- | --- |
| `bootstrap.sh` | Everything: packages, fonts, apps, mtxsave, configs, KDE, Git |
| `install.sh` | Only the config files. Existing ones move to `~/.local/state/dotfiles-backup/` |
| `kde/apply.sh` | Only the KDE settings |
| `packages/` | dnf packages, Flatpaks and language servers |
