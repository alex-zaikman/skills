#!/usr/bin/env bash
# Run with bash tests/survey.sh. Exercise discovery against a real Git index.
set -euo pipefail
survey="$(cd "$(dirname "$0")/.." && pwd)/skills/improve-repo-structure/scripts/survey.sh"
repo=$(mktemp -d)
trap 'rm -rf "$repo"' EXIT
cd "$repo"
git init -q
git config grep.patternType fixed
mkdir -p src/build tests
printf 'one\ntwo' > 'src/build/new language.unknown'
printf '#!/bin/sh\n' > tool
printf 'test\n' > tests/example.unknown
printf '// Vendored from another project\n' > imported.code
printf 'title\n' > README.MD
printf '{}\n' > fixture.json
printf 'bin\0ary\n' > binary
printf 'auto linguist-generated\nexternal linguist-vendored=true\n' > .gitattributes
printf 'generated\n' > auto
printf 'vendored\n' > external
git add .
printf 'local\n' > untracked

# Check categories without depending on ordering or column padding.
bash "$survey" | awk '
    /^[^ ]/ { group = $1; next }
    { sub(/^ +/, ""); sub(/  +/, " "); print group, $0 }
' | LC_ALL=C sort > actual
diff -u actual - <<'EXPECTED'
Data 1 fixture.json
Data 2 .gitattributes
Directories 1 .
Directories 1 src/build
Directories 1 tests
Root 1 README.MD
Source 1 tool
Source 2 src/build/new language.unknown
Test 1 tests/example.unknown
EXPECTED
