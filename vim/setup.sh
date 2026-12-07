#!/usr/bin/env bash
# Link this folder as ~/.vim. Vim reads ~/.vim/vimrc, so no ~/.vimrc is needed.
# Linux and macOS. Safe to re-run: a correct link is left alone, anything
# replaced is kept as <name>.bak.<timestamp>.
set -euo pipefail

src_dir=$(cd "$(dirname "$0")" && pwd -P)
dst_dir="$HOME/.vim"
stamp=$(date +%Y%m%d-%H%M%S)

backup() {
    if [ -e "$1" ] || [ -L "$1" ]; then
        mv "$1" "$1.bak.$stamp"
        echo "backup  $1 -> $1.bak.$stamp"
    fi
}

# Vim prefers ~/.vimrc over ~/.vim/vimrc, so a leftover one would shadow this config.
backup "$HOME/.vimrc"

# -ef compares the resolved files, so a link through a symlinked path still counts.
if [ -L "$dst_dir" ] && [ "$dst_dir" -ef "$src_dir" ]; then
    echo "ok      $dst_dir"
else
    backup "$dst_dir"
    ln -s "$src_dir" "$dst_dir"
    echo "link    $dst_dir -> $src_dir"
fi
