#!/data/data/com.termux/files/usr/bin/sh
set -eu

repo_dir=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
src="$repo_dir/termux/termux.properties"
dst="$HOME/.termux/termux.properties"

# Termux refuses to read termux.properties if it is a symlink, so deploy it as
# a real file instead of using Stow for this one.
mkdir -p "$HOME/.termux"
rm -f "$dst"
install -m 600 "$src" "$dst"

if command -v termux-reload-settings >/dev/null 2>&1; then
  termux-reload-settings
fi
