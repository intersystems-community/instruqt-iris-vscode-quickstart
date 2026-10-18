#!/bin/bash
set -e

EXTENSIONS_DIR=/home/coder/.local/share/code-server/extensions

required=(
  "intersystems-community.vscode-objectscript"
  "intersystems-community.servermanager"
  "intersystems.language-server"
)

missing=()
for ext in "${required[@]}"; do
  if ! ls "$EXTENSIONS_DIR" 2>/dev/null | grep -q "^${ext}-"; then
    missing+=("$ext")
  fi
done

if [ ${#missing[@]} -ne 0 ]; then
  echo "Missing extensions: ${missing[*]}"
  echo "Install the InterSystems ObjectScript Extension Pack or the three extensions above."
  exit 1
fi

echo "All required InterSystems extensions are installed."
