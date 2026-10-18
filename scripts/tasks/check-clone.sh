#!/bin/bash
set -e

PROJECT_DIR=/opt/intersystems/iris-vscode-quickstart

if [ ! -d "$PROJECT_DIR" ]; then
  echo "Project directory not found. Did you clone the repository?"
  exit 1
fi

if [ ! -d "$PROJECT_DIR/.git" ]; then
  echo "Project is not a git repository. Did you clone from GitHub?"
  exit 1
fi

remote=$(cd "$PROJECT_DIR" && git remote get-url origin 2>/dev/null || true)
if [[ ! "$remote" =~ github.com/intersystems-community/iris-vscode-quickstart ]]; then
  echo "The repository origin is not pointing to the expected GitHub repository: $remote"
  exit 1
fi

echo "Sample project cloned from GitHub."
