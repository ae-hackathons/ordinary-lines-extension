#!/bin/sh
set -eu
cd "$(dirname "$0")"
temp=$(mktemp -d "${TMPDIR:-/tmp}/finite-lines.XXXXXXXX")
trap 'rm -rf "$temp"' EXIT
mode=${1:-all}
case "$mode" in
    quick) base=. ;;
    all|layers|unpruned)
        base=$temp
        flag=
        if [ "$mode" = layers ]; then flag=-DLAYERS; fi
        if [ "$mode" = unpruned ]; then flag=-DUNPRUNED; fi
        echo "Regenerating both word lists ($mode)"
        "${CXX:-c++}" -std=c++17 -O3 -Wall -Wextra $flag sweep.cpp -o "$temp/sweep"
        "$temp/sweep" >"$base/words.txt" 2>"$temp/counts"
        diff -u counts.txt "$temp/counts"
        echo "17-point ordinary and orchard search counts agree."
        "$temp/sweep" equality >"$base/equal-words.txt" 2>"$temp/equal-counts"
        diff -u equal-counts.txt "$temp/equal-counts"
        echo "Equality search counts agree."
        if [ "$mode" != layers ]; then
            cmp words.txt "$base/words.txt"
            cmp equal-words.txt "$base/equal-words.txt"
        fi ;;
    *) echo "Usage: $0 [quick|all|layers|unpruned]" >&2; exit 2 ;;
esac
python3 -B check.py <"$base/words.txt" >"$temp/geometry"
diff -u checks.txt "$temp/geometry"
cat "$temp/geometry"
python3 -B equality.py <"$base/equal-words.txt" >"$temp/equality"
diff -u equality.txt "$temp/equality"
cat "$temp/equality"
python3 -B algebra.py <"$base/words.txt" >"$temp/algebra"
diff -u algebra.txt "$temp/algebra"
echo "Coordinate check on all 52 representatives also agrees."
if [ "$mode" = quick ]; then echo "Used bundled word lists. Enumeration was skipped."; fi
