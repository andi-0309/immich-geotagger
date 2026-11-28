#!/usr/bin/env bash
# Keep the plain-text SDK pin usable by CI and the F-Droid build recipe.
set -euo pipefail
root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
version="$(cat "$root/.flutter-version")"

if [[ ! "$version" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
  echo "Expected one stable Flutter version in .flutter-version." >&2
  exit 1
fi

case "${1:-version}" in
  version) printf '%s\n' "$version" ;;
  verify)
    sdk_info="$("${2:-flutter}" --suppress-analytics --version --machine)"
    python3 -c '
import json
import sys

expected = sys.argv[1]
actual = json.load(sys.stdin)["frameworkVersion"]
if actual != expected:
    sys.exit(f"Flutter SDK mismatch: expected {expected}, got {actual}")
print(f"Verified Flutter SDK {actual}")
' "$version" <<< "$sdk_info"
    ;;
  *) echo "Usage: $0 [version | verify [flutter-binary]]" >&2; exit 2 ;;
esac
