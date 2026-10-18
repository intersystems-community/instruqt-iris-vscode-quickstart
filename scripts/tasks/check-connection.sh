#!/bin/bash
set -e

SETTINGS_FILE=/opt/intersystems/iris-vscode-quickstart/.vscode/settings.json

if [ ! -f "$SETTINGS_FILE" ]; then
  echo ".vscode/settings.json not found. Create it in the project folder and add objectscript.conn."
  exit 1
fi

# Verify the required connection keys are present and point at the IRIS container.
host=$(jq -r 'try ."objectscript.conn".host catch null' "$SETTINGS_FILE")
port=$(jq -r 'try ."objectscript.conn".port catch null' "$SETTINGS_FILE")
ns=$(jq -r 'try ."objectscript.conn".ns catch null' "$SETTINGS_FILE")
active=$(jq -r 'try ."objectscript.conn".active catch null' "$SETTINGS_FILE")

if [ "$host" != "iris" ] || [ "$port" != "52773" ] || [ "$ns" != "USER" ] || [ "$active" != "true" ]; then
  echo "objectscript.conn is not configured correctly (host=$host, port=$port, ns=$ns, active=$active)"
  exit 1
fi

# The credentials are configured by the user in the project settings.
username=$(jq -r 'try ."objectscript.conn".username catch null' "$SETTINGS_FILE")
password=$(jq -r 'try ."objectscript.conn".password catch null' "$SETTINGS_FILE")

if [ "$username" != "_SYSTEM" ] || [ "$password" != "SYS" ]; then
  echo "objectscript.conn credentials are not configured correctly"
  exit 1
fi

echo "objectscript.conn is configured in the project settings."
