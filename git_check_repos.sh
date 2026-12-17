#!/usr/bin/env bash
set -euo pipefail

target="${1:-.}"

for d in "$target"/*/; do
    if [ -e "$d/.git" ] && [ -n "$(git -C "$d" status --porcelain)" ]; then
        echo "${d%/}"
    fi
done

