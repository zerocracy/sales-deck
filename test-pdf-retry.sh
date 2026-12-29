#!/usr/bin/env bash
# SPDX-FileCopyrightText: Copyright (c) 2024-2026 Zerocracy
# SPDX-License-Identifier: MIT

set -euo pipefail

root=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
cp "$root/Makefile" "$work"
cd "$work"
mkdir bin
export PATH="$work/bin:$PATH"
cat > bin/latexmk <<'LATEXMK'
#!/usr/bin/env bash
set -euo pipefail
output=${!#}
output=${output%.tex}.pdf
if [[ ${FAIL_LATEX:-0} == 1 ]]; then
  printf "incomplete\n" > "$output"
  touch failed-once
  exit 12
fi
printf "complete\n" > "$output"
LATEXMK
chmod +x bin/latexmk
cat > bin/wget <<'WGET'
#!/usr/bin/env bash
set -euo pipefail
case "${!#}" in
  */logo.svg) printf "<svg/>\n" > "$3" ;;
  */palette.css) printf ".steel{color:#010203}\n" > "$3" ;;
  *) exit 2 ;;
esac
WGET
chmod +x bin/wget
touch .latexmkrc pitch.cls sales-deck.tex
if FAIL_LATEX=1 make --no-print-directory sales-deck.pdf; then
  echo 'Expected the interrupted PDF build to fail' >&2
  exit 1
fi
test -f failed-once
make --no-print-directory sales-deck.pdf
test "$(cat sales-deck.pdf)" = complete
