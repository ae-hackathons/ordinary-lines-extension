#!/bin/sh
set -eu
cd "$(dirname "$0")"
temp=$(mktemp -d "${TMPDIR:-/tmp}/threshold.XXXXXXXX")
trap 'rm -rf "$temp"' EXIT
run() {
    "${CXX:-c++}" -std=c++17 -O3 -Wall -Wextra "$1.cpp" -o "$temp/$1"
    "$temp/$1" >"$temp/$2" 2>"$temp/$1.stderr" || {
        cat "$temp/$1.stderr" >&2
        exit 1
    }
    diff -u "$2" "$temp/$2"
    cat "$temp/$2"
}
case ${1:-all} in
    all)
        run near counts.txt
        run audit audit.txt
        run two two.txt
        diff -u words.txt "$temp/two.stderr"
        ;;
    quick)
        echo "Using the saved search outputs."
        ;;
    *) echo "Usage: $0 [quick|all]" >&2; exit 2 ;;
esac
python3 -B bounds.py
python3 -B pappus.py >"$temp/witnesses.txt"
diff -u witnesses.txt "$temp/witnesses.txt"
cat "$temp/witnesses.txt"
