#!/bin/sh
set -eu
cd "$(dirname "$0")"
tmp=$(mktemp -d "${TMPDIR:-/tmp}/line-audit.XXXXXXXX")
trap 'rm -f "$tmp/bridge" "$tmp/stress.txt" "$tmp/bridge.txt"; rmdir "$tmp"' EXIT
python3 stress.py > "$tmp/stress.txt"
diff -u stress.txt "$tmp/stress.txt"
echo "Pair counts, rotations, coordinates and projections passed."
"${CXX:-c++}" -std=c++17 -O3 -Wall -Wextra -pedantic bridge.cpp -o "$tmp/bridge"
"$tmp/bridge" > "$tmp/bridge.txt"
diff -u bridge.txt "$tmp/bridge.txt"
echo "Two-ended search and positive controls passed."
