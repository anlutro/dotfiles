#!/usr/bin/env sh

root=$(dirname "$(realpath "$0")")

update_repo_dir() {
    cd "$1" || continue
    echo "Updating $1"
    git checkout -q .
    git pull -q
    makepkg --syncdeps --install --needed
}

if [ -n "$1" ]; then
    # could be the full url of a repo, or just a repo name, with or without .git at the end
    name=$(basename "$1" .git)
    if [ ! -e "$root/vendor-aur/$name" ]; then
        git clone "$1" "$root/vendor-aur/$name"
    fi
    update_repo_dir "$root/vendor-aur/$name"
else
    for dir in $root/vendor-aur/*/; do
        update_repo_dir "$dir"
    done
fi
