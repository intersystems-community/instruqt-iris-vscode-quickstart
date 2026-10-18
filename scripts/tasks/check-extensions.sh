#!/bin/bash
set -e

EXTENSIONS_DIR=/home/coder/.local/share/code-server/extensions

required=(
  "intersystems.objectscript"
  "intersystems.servermanager"
)

missing=()
for ext in "${required[@]}"; do
  if ! ls "$EXTENSIONS_DIR" 2>/dev/null | grep -q "^${ext}-"; then
    missing+=("$ext")
  fi
done

if [ ${#missing[@]} -ne 0 ]; then
  echo "Missing extensions: ${missing[*]}"
  exit 1
fi

# The SQLTools extension may be the community one or the InterSystems driver.
if ! ls "$EXTENSIONS_DIR" 2>/dev/null | grep -qE "^(intersystems\.sqltools|mtxr\.sqltools)-"; then
  echo "Warning: SQLTools extension not found, but required extensions are present."
fi

echo "Required InterSystems extensions are installed."
