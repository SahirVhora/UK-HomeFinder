#!/usr/bin/env bash
set -euo pipefail
output="${1:-_site}"
case "$output" in ""|/|.) echo "Refusing unsafe artifact path: $output" >&2; exit 1 ;; esac
rm -rf "$output"
mkdir -p "$output"
cp index.html favicon.svg preview.svg robots.txt sitemap.xml _headers "$output/"
printf '' > "$output/.nojekyll"
for forbidden in tests scripts .github README.md LICENSE CONTRIBUTING.md SECURITY.md package.json package-lock.json playwright.config.js CLAUDE.md pipeline config docs; do
  if [ -e "$output/$forbidden" ]; then
    echo "Forbidden path in Pages artifact: $forbidden" >&2
    exit 1
  fi
done
