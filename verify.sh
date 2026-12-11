#!/usr/bin/env bash
# Verify the entry: run main.ts twice into fresh output dirs and check the
# result is a single line of 1-199 characters, identical both times.
set -euo pipefail
cd "$(dirname "$0")"

for run in 1 2; do
  rm -rf "/tmp/makefun-verify-$run"
  MAKEFUN_OUTPUT_DIR="/tmp/makefun-verify-$run" node main.ts
done

cmp -s "/tmp/makefun-verify-1/entry.txt" "/tmp/makefun-verify-2/entry.txt" \
  || { echo "FAIL: runs differ"; exit 1; }

chars=$(node -e 'const s=require("node:fs").readFileSync("/tmp/makefun-verify-1/entry.txt","utf8"); console.log([...s].length)')
lines=$(wc -l < "/tmp/makefun-verify-1/entry.txt")
echo "chars=$chars lines=$lines"
echo "content: $(cat /tmp/makefun-verify-1/entry.txt)"

if [ "$chars" -ge 1 ] && [ "$chars" -le 199 ] && [ "$lines" -eq 0 ]; then
  echo "PASS: single line, $chars characters, deterministic"
else
  echo "FAIL: chars=$chars lines=$lines (expected 1-199 chars, 0 newlines)"
  exit 1
fi
