# ~/.zshenv — environment for every zsh invocation.
# Keep lightweight: no prompt, plugins, or completion setup.

# Deduplicate PATH while preserving the first occurrence.
typeset -U path

# Optional untracked phone-specific overrides. Never commit this file.
if [[ -r "$HOME/.config/zsh/local.zsh" ]]; then
  source "$HOME/.config/zsh/local.zsh"
fi

# User-local executables (uv tools, downloaded binaries, scripts).
if [[ -d "$HOME/.local/bin" ]]; then
  path=("$HOME/.local/bin" "${path[@]}")
fi

# mise shims for non-interactive shells. Interactive activation is in .zshrc.
if command -v mise >/dev/null 2>&1; then
  eval "$(mise activate zsh --shims)"
fi

# mise prepends shims through PATH as a scalar; restore a deduplicated path array.
path=("${(@s.:.)PATH}")
path=("${(@)path:#}")
export PATH
