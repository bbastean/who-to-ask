#!/usr/bin/env bash
# Copies the canonical reference files in shared/ into each skill's references/ folder.
# Each skill keeps its own copy so it works on its own when uploaded to a tool that
# takes one skill at a time. Edit files in shared/, then run this script.
set -euo pipefail
cd "$(dirname "$0")/.."

copy() {  # copy <file> <skill>...
  local file="$1"; shift
  for skill in "$@"; do
    mkdir -p "skills/$skill/references"
    cp "shared/$file" "skills/$skill/references/$file"
  done
}

copy profile-format.md who-to-ask-interview who-to-ask-import who-to-ask-find who-to-ask-maintain
copy taxonomy-rules.md who-to-ask-setup who-to-ask-interview who-to-ask-import who-to-ask-find who-to-ask-maintain
copy question-bank.md  who-to-ask-interview who-to-ask-maintain

echo "References synced."
