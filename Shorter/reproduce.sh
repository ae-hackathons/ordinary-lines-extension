#!/bin/sh
set -eu
cd "$(dirname "$0")"
temp=$(mktemp -d "${TMPDIR:-/tmp}/shorter.XXXXXXXX")
trap 'rm -rf "$temp"' EXIT
run() {
    "${CXX:-c++}" -std=c++17 -O3 -Wall -Wextra "$@" three.cpp -o "$temp/run"
}
python3 -B verify_rows.py
more_even() {
    run -DMORE_EVEN
    "$temp/run" >"$temp/extra" 2>"$temp/extra-words"
    diff -u extensions.txt "$temp/extra"
    test ! -s "$temp/extra-words"
    cat "$temp/extra"
}
case ${1:-all} in
    all)
        run
        "$temp/run" $(python3 -B verify_rows.py --sizes) >"$temp/counts" 2>"$temp/words"
        diff -u counts.txt "$temp/counts"
        cmp words.txt "$temp/words"
        cat "$temp/counts"
        more_even
        ;;
    extra)
        more_even
        ;;
    control)
        run -DNO_MOTION
        "$temp/run" 16 18 20 22 17 19 21 23 43 47 51 57 >"$temp/counts" 2>"$temp/words"
        diff -u control.txt "$temp/counts"
        cmp words.txt "$temp/words"
        cat "$temp/counts"
        "${CXX:-c++}" -std=c++17 -O3 -Wall -Wextra even.cpp -o "$temp/even"
        "$temp/even" >"$temp/even.txt"
        diff -u even.txt "$temp/even.txt"
        cat "$temp/even.txt"
        ;;
    twenty-two)
        run -DONLY22
        "$temp/run" >"$temp/22" 2>"$temp/22-words"
        awk '$1 == 22' counts.txt extensions.txt >"$temp/expected"
        diff -u "$temp/expected" "$temp/22"
        test ! -s "$temp/22-words"
        cat "$temp/22"
        exit 0 ;;
    quick)
        echo "Using saved search output." ;;
    *) echo "Usage: $0 [quick|control|extra|twenty-two|all]" >&2; exit 2 ;;
esac
python3 -B check.py <words.txt >"$temp/witnesses" 2>"$temp/checks"
cmp witnesses.txt "$temp/witnesses"
diff -u checks.txt "$temp/checks"
cat "$temp/checks"
