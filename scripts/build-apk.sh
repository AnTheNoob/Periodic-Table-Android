#!/bin/sh
set -eu

repo_root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
output_path=${1:-"$repo_root/build/periodic-table-unsigned.apk"}

if ! command -v apktool >/dev/null 2>&1; then
    printf '%s\n' "Error: apktool is required to build this project." >&2
    exit 127
fi

case "$output_path" in
    /*) ;;
    *) output_path="$repo_root/$output_path" ;;
esac

mkdir -p "$(dirname -- "$output_path")"
apktool b "$repo_root" -o "$output_path"
printf 'Built unsigned APK: %s\n' "$output_path"
