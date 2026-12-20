#!/bin/sh
set -eu
cd "$(dirname "$0")"
temp=$(mktemp -d "${TMPDIR:-/tmp}/nineteen.XXXXXXXX")
trap 'rm -rf "$temp"' EXIT
mode=${1:-all}
expected=
words=$temp/words
case "$mode" in
    quick) words=words.txt ;;
    all|wide)
        flag=
        if [ "$mode" = wide ]; then flag=-DWIDE; expected=wide-; fi
        "${CXX:-c++}" -O3 -Wall -Wextra -std=c++17 -pthread $flag sweep.cpp -o "$temp/sweep"
        "$temp/sweep" "${JOBS:-3}" all >"$words" 2>"$temp/counts"
        diff -u "${expected}counts.txt" "$temp/counts"
        if [ "$mode" = all ]; then cmp words.txt "$words"; fi
        cat "$temp/counts" ;;
    *) echo "Usage: $0 [quick|all|wide]" >&2; exit 2 ;;
esac
python3 -B check.py <"$words" >"$temp/checks"
diff -u "${expected}checks.txt" "$temp/checks"
cat "$temp/checks"
python3 -B orchards.py >"$temp/examples"
diff -u examples.txt "$temp/examples"
cat "$temp/examples"
if [ "$mode" = quick ]; then echo "Replayed the saved list. Search skipped."; fi
