#!/bin/sh

if [ $# -lt 2 ]; then
    echo >&2 "usage: $0 <file> <github user>"
    exit 1
fi

if [ "$1" = "-" ]; then
    file=/dev/stdin
else
    file=$(readlink -f "$1")
    if [ ! -f "$file" ]; then
        echo >&2 "$file does not exist or is not a file"
        exit 1
    fi
fi
github="$2"

if ! echo "$github" | grep -qF github.com; then
    github="https://github.com/${github}"
fi
if ! echo "$github" | grep -q \.keys$; then
    github="${github}.keys"
fi
if ! echo "$github" | grep -qP '^https\:\/\/github\.com/[^/]+\.keys$'; then
    echo >&2 "$github is not a valid github public key url"
    exit 1
fi

key_filename=$(basename "$github")
keyfile="$HOME/.ssh/pubkeys/$key_filename"

echo >&2 "encrypting file $file with github key $github"
wget -q -O "$keyfile" "$github"
age --encrypt --armor --recipients-file="$keyfile" "$file"
