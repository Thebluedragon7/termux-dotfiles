# ~/.zshrc — interactive zsh configuration for Termux.

# Custom login greeting (the default Termux MOTD is suppressed by ~/.hushlogin).
if [[ -o login && -t 0 ]]; then
  print -r -- $'\e[1;36mWelcome to the dragon\'s nest, Blue Dragon.\e[0m'
fi

export ZSH="${ZSH:-$HOME/.oh-my-zsh}"
ZSH_THEME=""
DISABLE_AUTO_UPDATE="true"
zstyle ':omz:update' mode disabled
plugins=(git)

if [[ -r "$ZSH/oh-my-zsh.sh" ]]; then
  source "$ZSH/oh-my-zsh.sh"
fi

# mise: interactive activation. Non-interactive shims are in .zshenv.
if command -v mise >/dev/null 2>&1; then
  eval "$(mise activate zsh)"
fi

# mise sets PATH as a scalar; deduplicate again.
typeset -U path
path=("${(@s.:.)PATH}")
path=("${(@)path:#}")
export PATH

# Starship owns the prompt; the OMZ theme is intentionally empty.
if command -v starship >/dev/null 2>&1; then
  eval "$(starship init zsh)"
fi

# Modular configuration (files are optional until they exist).
ZSH_CONFIG_DIR="$HOME/.config/zsh"
for _file in aliases.zsh functions.zsh tools.zsh; do
  if [[ -r "$ZSH_CONFIG_DIR/$_file" ]]; then
    source "$ZSH_CONFIG_DIR/$_file"
  fi
done
unset _file

# Inline suggestions use zsh's own loaded history.
ZSH_AUTOSUGGEST_STRATEGY=(history)

# zsh-users plugins live under OMZ's custom plugin directory.
ZSH_CUSTOM="${ZSH_CUSTOM:-$ZSH/custom}"
if [[ -r "$ZSH_CUSTOM/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh" ]]; then
  source "$ZSH_CUSTOM/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh"
fi

# direnv: optional hook (only if installed later).
if command -v direnv >/dev/null 2>&1; then
  eval "$(direnv hook zsh)"
fi

# zsh-syntax-highlighting must be sourced last, after other widget hooks.
if [[ -r "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" ]]; then
  source "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
fi
