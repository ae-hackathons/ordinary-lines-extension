#!/bin/sh
set -eu
cd "$(dirname "$0")"
here=$PWD
mode=${1:-all}
case "$mode" in
  all|geometry)
    deps=${MATHLIB_PATH:-}
    if [ -z "$deps" ]; then deps=$(lake env printenv LEAN_PATH); fi
    deps=$(python3 -c 'import os,sys
print(os.pathsep.join(os.path.abspath(d) for d in sys.argv[1].split(os.pathsep) if d and d!="."))' "$deps") ;;
  finite|inputs) ;;
  *) echo 'usage: sh verify.sh [finite|geometry|inputs|all]' >&2; exit 2 ;;
esac
t=$(mktemp -d "${TMPDIR:-/tmp}/line-check.XXXXXXXX")
trap 'rm -rf "$t"' EXIT
cp *.lean lean-toolchain *.py ordinary.txt sweep.cpp "$t/"
cd "$t"
export PYTHONDONTWRITEBYTECODE=1
if [ "$mode" = inputs ]; then
  python3 generate.py
  python3 JoinParts.py
  for f in Rows*.lean Proof*.lean Check*.lean Fifteen.lean; do cmp "$f" "$here/$f"; done
  "${CXX:-c++}" -O3 -std=c++17 sweep.cpp -o sweep
  ./sweep ordinary > candidate.txt
  cmp ordinary.txt candidate.txt
  python3 build_cases.py > candidate.lean
  cmp Forty.lean candidate.lean
  echo 'All generated Lean inputs and all 40 ordinary words match.'
  exit 0
fi
lean --version
if [ "$mode" != geometry ]; then
  python3 replay.py
fi
if [ "$mode" != finite ]; then
  export LEAN_PATH=".:$deps"
  for mod in Types Quad Examples Pappus Forty Determinant Cross RealPappus Chart Events; do
    echo "Checking $mod"
    lean -j1 -DwarningAsError=true -o "$mod.olean" "$mod.lean"
  done
  if [ "$mode" = all ]; then
    lean -j1 -DwarningAsError=true -o Corollaries.olean Corollaries.lean
    lean -j1 -DwarningAsError=true -o Negative.olean Negative.lean
    lean -j1 -DwarningAsError=true Audit.lean > verified.new
    diff -u "$here/verified.txt" verified.new
    cat verified.new
  fi
fi
