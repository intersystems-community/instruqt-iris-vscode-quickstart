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

remote=$(git -c safe.directory="$PROJECT_DIR" -C "$PROJECT_DIR" remote get-url origin 2>/dev/null || true)
if [[ ! "$remote" =~ ^(https://github\.com/|git@github\.com:)intersystems-community/iris-vscode-quickstart(\.git)?$ ]]; then
  echo "The repository origin is not pointing to the expected GitHub repository: $remote"
  exit 1
fi

echo "Sample project cloned from GitHub."
