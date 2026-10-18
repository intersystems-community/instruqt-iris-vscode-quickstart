#!/bin/bash
set -e

LAUNCH_FILE=/opt/intersystems/iris-vscode-quickstart/.vscode/launch.json

if [ ! -f "$LAUNCH_FILE" ]; then
  echo "Debug configuration (.vscode/launch.json) not found."
  exit 1
fi

echo "Debug configuration created."
