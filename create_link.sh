#!/usr/bin/env bash
set -e

repo_dir="$(cd "$(dirname "$0")" && pwd)"

dotfiles="$(ls -F -d .* | grep -v / | grep -v .DS_Store)"
for dotfile in $dotfiles; do
  echo "$dotfile"
  ln -sf $repo_dir/$dotfile ~/$dotfile
done
