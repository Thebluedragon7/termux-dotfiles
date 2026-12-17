# termux-dotfiles

Termux-specific zsh, Starship, mise, and Git configuration for Android, managed
with GNU Stow. This repo is intentionally separate from the Arch workstation
dotfiles because Termux uses a bionic userland under `$PREFIX` rather than `/usr`.

## Layout

```text
stow/
  git/.gitconfig
  mise/.config/mise/config.toml
  starship/.config/starship.toml
  termux/.termux/termux.properties
  zsh/.hushlogin
  zsh/.zshenv
  zsh/.zshrc
  zsh/.config/zsh/local.zsh.example
```

`~/.oh-my-zsh` and its custom plugins are installed dependencies, not tracked here.
Secrets, SSH keys, `local.zsh`, and OpenCode state/config are never tracked.

## Prerequisites

```sh
pkg install zsh git curl stow starship mise
```

Oh My Zsh and the two zsh-users plugins live outside the repo:

```sh
git clone --depth=1 https://github.com/ohmyzsh/ohmyzsh.git "$HOME/.oh-my-zsh"
git clone --depth=1 https://github.com/zsh-users/zsh-autosuggestions.git \
  "$HOME/.oh-my-zsh/custom/plugins/zsh-autosuggestions"
git clone --depth=1 https://github.com/zsh-users/zsh-syntax-highlighting.git \
  "$HOME/.oh-my-zsh/custom/plugins/zsh-syntax-highlighting"
```

## Stow

Simulate first, then apply one package at a time:

```sh
cd "$HOME/termux-dotfiles"
stow --simulate --verbose --no-folding -d stow -t "$HOME" zsh
stow --verbose --no-folding -d stow -t "$HOME" zsh
```

Replace `zsh` with `starship`, `mise`, or `git` for the other packages. Do not
use `--adopt` or wildcard package lists.

## Notes

- **mise:** activated in zsh, but language runtimes (Node, Python, Bun, etc.)
  stay on native Termux packages. mise's prebuilt glibc tools are not reliable
  under Android/bionic. Add project-level tools only when they support Android.
- **zsh plugins:** autosuggestions and syntax highlighting are sourced at the end
  of `.zshrc`, with syntax highlighting last.
- **Greeting:** `~/.hushlogin` suppresses the default Termux MOTD; interactive
  login shells print the custom Blue Dragon greeting from `.zshrc`.
- **Termux extra keys:** `termux.properties` defines two extra-key rows for the
  Termux app (ESC/…/PGUP and TAB/CTRL/ALT/arrows/…). Acode's terminal has its own
  key UI and is unaffected.
- **Starship:** based on the Arch config with Nerd Font icons. The Android-only
  battery module was removed because `/sys/class/power_supply/BAT*` does not exist.
- **Font:** Termux uses `~/.termux/font.ttf` (Fira Code Nerd Font Mono is installed
  locally). Acode bundles vanilla Fira Code, so Nerd Font glyphs may not render in
  Acode's embedded terminal.
- **Local overrides:** copy `.config/zsh/local.zsh.example` to
  `~/.config/zsh/local.zsh`; it is gitignored.
- **SSH/Git:** `~/.ssh/config` and keys are configured separately and not tracked.
