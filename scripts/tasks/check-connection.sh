#!/bin/bash
set -e

SETTINGS_FILE=/opt/intersystems/iris-vscode-quickstart/.vscode/settings.json

if [ ! -f "$SETTINGS_FILE" ]; then
  echo ".vscode/settings.json not found. Create it in the project folder and add objectscript.conn."
  exit 1
fi

required_settings=(
  '"objectscript\.conn"[[:space:]]*:'
  '"active"[[:space:]]*:[[:space:]]*true'
  '"host"[[:space:]]*:[[:space:]]*"iris"'
  '"port"[[:space:]]*:[[:space:]]*52773'
  '"ns"[[:space:]]*:[[:space:]]*"USER"'
  '"username"[[:space:]]*:[[:space:]]*"_SYSTEM"'
  '"password"[[:space:]]*:[[:space:]]*"SYS"'
)

for setting in "${required_settings[@]}"; do
  if ! grep -Eq "$setting" "$SETTINGS_FILE"; then
    echo "objectscript.conn is not configured correctly in .vscode/settings.json."
    exit 1
  fi
done

echo "objectscript.conn is configured in the project settings."
