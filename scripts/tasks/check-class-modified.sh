#!/bin/bash
set -e

CLASS_FILE=/opt/intersystems/iris-vscode-quickstart/src/VSCodeQuickstart/Greeter.cls

if [ ! -f "$CLASS_FILE" ]; then
  echo "Greeter.cls not found. Make sure the project is open."
  exit 1
fi

# The original file contains this exact line. Any edit should change it.
if grep -q 'set message = "Hello, "_name_"!' "$CLASS_FILE"; then
  echo "Greeter.cls has not been modified yet."
  exit 1
fi

echo "Greeter.cls has been edited."
