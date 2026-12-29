# dotfiles

My Fedora KDE setup: Neovim, tmux, mtxsave, Bash, Konsole, KDE settings, fonts
and apps.

## New computer

Start from Fedora KDE:

```bash
sudo dnf install -y git
git clone https://github.com/riccardoori11/dotfiles.git ~/dotfiles
~/dotfiles/bootstrap.sh
```

Then log out and back in.

These are my personal settings, so read the scripts before running them. For
example, `bootstrap.sh` sets an Italian keyboard layout.

| File | Purpose |
| --- | --- |
| `bootstrap.sh` | Everything: packages, fonts, apps, mtxsave, configs, KDE, Git |
| `install.sh` | Only the config files. Existing ones move to `~/.local/state/dotfiles-backup/` |
| `kde/apply.sh` | Only the KDE settings |
| `packages/` | dnf packages, Flatpaks and language servers |

## Not automated

- **Secrets:** SSH and GPG keys, browser profiles, Claude and Codex sign-ins. Sign in again or move them yourself.
- **Files outside Git:** documents, uncommitted work and mtxsave's saved sessions.
- **Apps from their own sites:** Brave, Docker, VirtualBox, Discord, Kathara, ChatGPT, Claude Desktop, Claude Code, Codex.
- **Toolchains:** Lean (`elan`) and the RISC-V GCC and QEMU in `~/egos`.
- **Touchpad speed:** set it in System Settings, since it is stored per device.

## Debugging C and C++ in Neovim

Leader is Space.

| Key | Action |
| --- | --- |
| `<leader>dc` | Compile the current file with debug symbols (`:CppBuild`) |
| `<leader>ds` | Compile and run with AddressSanitizer and UBSan (`:CppSanitize`) |
| `F9` / `<leader>dB` | Breakpoint / conditional breakpoint |
| `F5` | Start or continue |
| `F10` / `F11` / `F12` | Step over / into / out |
| `<leader>de` | Evaluate the expression under the cursor or selection |
| `<leader>du` | Toggle the debugger UI |
| `<leader>dl` / `<leader>dq` | Run last / stop |

`:CppBuild` compiles one file. For larger projects, build with `-g` using your
own build system, then press `F5` and choose the program.
