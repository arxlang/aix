#!/usr/bin/env bash
set -euo pipefail

root=$(pwd)
workspace=$(mktemp -d)
trap 'rm -rf "$workspace"' EXIT
python -m venv "$workspace/venv"
cd "$workspace"
bin="$workspace/venv/bin"
unset PYTHONPATH
"$bin/python" -m pip install "$root"/dist/airx-*.whl
"$bin/python" -m pip check
"$bin/aix" --version
"$bin/aix" test "$root/tests/aix"
"$bin/aix" --show-llvm-ir "$root/examples/fib.aix" > fib.ll
grep -q 'define i32 @"main"' fib.ll
"$bin/aix" --run "$root/examples/fib.aix" > output.txt
grep -Fxq '55' output.txt
