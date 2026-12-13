#!/usr/bin/env bash
# Builds one .zip per skill in dist/, for tools that take skill uploads
# (for example Claude.ai Settings > Capabilities > Skills, or the Gemini app).
set -euo pipefail
cd "$(dirname "$0")/.."
bash scripts/sync-shared.sh
rm -rf dist && mkdir -p dist
for dir in skills/*/; do
  name="$(basename "$dir")"
  (cd skills && zip -qr "../dist/$name.zip" "$name")
  echo "dist/$name.zip"
done
