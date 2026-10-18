#!/bin/bash
set -e

PROJECT_DIR=/opt/intersystems/iris-vscode-quickstart

if [ ! -d "$PROJECT_DIR/.git" ]; then
  echo "Project is not a git repository."
  exit 1
fi

commit_count=$(cd "$PROJECT_DIR" && git rev-list --count HEAD 2>/dev/null || echo 0)

if [ "$commit_count" -lt 1 ]; then
  echo "No commits found. Commit your changes with Git."
  exit 1
fi

echo "At least one commit exists in the repository."
