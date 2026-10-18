#!/bin/bash
set -e

PROJECT_DIR=/opt/intersystems/iris-vscode-quickstart

if [ ! -d "$PROJECT_DIR/.git" ]; then
  echo "Project is not a git repository."
  exit 1
fi

unpushed_count=$(cd "$PROJECT_DIR" && git rev-list --count '@{upstream}..HEAD' 2>/dev/null || echo 0)

if [ "$unpushed_count" -lt 1 ]; then
  echo "No learner commit found. Commit your changes with Git."
  exit 1
fi

echo "A new local commit exists in the repository."
