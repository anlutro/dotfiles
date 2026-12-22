#!/usr/bin/env sh

root=$(dirname "$(realpath "$0")")

for dir in $root/vendor-aur/*/; do
    cd "$dir" || continue
    echo "Updating $dir"
    git checkout -q .
    git pull -q
    makepkg --syncdeps --install --needed
done
