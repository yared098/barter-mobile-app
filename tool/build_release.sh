#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$repo_root"

if [[ ! -f android/key.properties ]]; then
  echo "Missing android/key.properties; configure release signing before building." >&2
  exit 1
fi

if [[ -f .env ]] && grep -Eiq \
  '^[[:space:]]*(SHOW_DEV_HELPERS[[:space:]]*=[[:space:]]*true|DEV_TEST_(EMAIL|PASSWORD)[[:space:]]*=[[:space:]]*[^[:space:]#])' \
  .env; then
  echo "Remove enabled dev helpers and test credentials from .env before release." >&2
  echo ".env is bundled with the app and can be extracted from the package." >&2
  exit 1
fi

umask 077
symbol_root="${XDG_DATA_HOME:-$HOME/.local/share}/barter_ethio/symbols"
mkdir -p "$symbol_root"
symbol_dir="$(mktemp -d "$symbol_root/release-$(date -u +%Y%m%dT%H%M%SZ)-XXXXXX")"

flutter build appbundle \
  --release \
  --obfuscate \
  --split-debug-info="$symbol_dir"

printf 'Release bundle: build/app/outputs/bundle/release/app-release.aab\n'
printf 'Keep these symbol files private for crash symbolication: %s\n' "$symbol_dir"
