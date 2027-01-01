#!/usr/bin/env bash
# Check local links after copying skills without the shared directory.
set -euo pipefail
cd "$(dirname "$0")/.."
project=$(mktemp -d)
trap 'rm -rf "$project"' EXIT
cp -RL skills "$project/"
cd "$project/skills"

for doc in */SKILL.md */references/*.md; do
    while IFS= read -r target; do
        [[ -f "${doc%/*}/$target" ]] || {
            echo "$doc links to missing $target" >&2
            exit 1
        }
    done < <(grep -Eo '\]\([[:alnum:]_./-]+\.(md|sh)\)' "$doc" | tr -d ']()')
done
