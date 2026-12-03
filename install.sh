#!/usr/bin/env bash
# Link this repo's Herdr layouts into the Herdr app's layouts folder.
# Re-run after adding a layout. Existing real files are kept as <name>.pre-link-<time>.
set -euo pipefail

repo="$(cd "$(dirname "$0")" && pwd)"
home="${HERDR_APP_HOME:-$HOME/.config/herdr-app}"
dest="$home/layouts"
mkdir -p "$dest"
stamp="$(date +%Y%m%d-%H%M%S)"

for src in "$repo"/layouts/*; do
  name="$(basename "$src")"
  target="$dest/$name"
  if [ -e "$target" ] && [ ! -L "$target" ]; then
    mv "$target" "$target.pre-link-$stamp"
    echo "kept old $name as $name.pre-link-$stamp"
  fi
  ln -sfn "$src" "$target"
  echo "linked $target -> $src"
done
