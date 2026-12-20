#!/bin/sh
set -eu
cd "$(dirname "$0")"
node_bin=${NODE:-node}
if [ -z "${NODE:-}" ] && ! command -v node >/dev/null 2>&1; then
    node_bin="$HOME/.cache/codex-runtimes/codex-primary-runtime/dependencies/node/bin/node"
fi
if ! command -v "$node_bin" >/dev/null 2>&1; then
    echo "Set NODE to a modern Node.js executable." >&2
    exit 1
fi
tmp=$(mktemp -d "${TMPDIR:-/tmp}/ordinary-lines.XXXXXXXX")
trap 'rm -f "$tmp/python.txt" "$tmp/javascript.txt"; rmdir "$tmp"' EXIT
python3 check.py > "$tmp/python.txt"
diff -u python.txt "$tmp/python.txt"
echo "Python 15-point checks passed."
"$node_bin" sweep.js > "$tmp/javascript.txt"
diff -u javascript.txt "$tmp/javascript.txt"
echo "JavaScript 15- and 17-point checks and exact examples passed."
