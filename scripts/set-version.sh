#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."

version="${1:-}"
if [[ ! "$version" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
  echo "Usage: $0 <x.y.z>" >&2
  exit 1
fi

for file in plugin.json .claude-plugin/plugin.json .codex-plugin/plugin.json gemini-extension.json; do
  perl -pi -e "s/^  \"version\": \"[^\"]+\"/  \"version\": \"$version\"/" "$file"
  grep -q "^  \"version\": \"$version\"" "$file" || { echo "$file has no version" >&2; exit 1; }
done

echo "Version $version"
