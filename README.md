# VS Code: QuickStart for InterSystems IRIS

An Instruqt Lab 2.0 tutorial that teaches InterSystems developers how to set up VS Code: for IRIS development.

## Learning objectives

- Install and verify the InterSystems ObjectScript Extension Pack.
- Connect VS Code: to a live IRIS server.
- Pull a sample project from GitHub.
- Edit, compile, and run ObjectScript code from the editor.
- Debug code with breakpoints.
- Commit changes with Git.

## Lab structure

- `main.hcl` — lab metadata, chapters, pages, and tasks.
- `sandbox.hcl` — IRIS and VS Code:/code-server containers.
- `tabs.hcl` — service and terminal tabs.
- `layouts.hcl` — UI layouts for different activities.
- `instructions/` — English markdown content.
- `scripts/` — setup and task validation scripts.
- `files/sample-project/` — files for the sample ObjectScript project.

## Sample project repository

The tutorial instructs learners to clone a separate, minimal ObjectScript project:

```text
https://github.com/intersystems-community/iris-vscode-quickstart.git
```

The contents of `files/sample-project/` should be pushed to that repository before the Lab is published.

The Lab definition files (this directory) are synced to the Instruqt-connected repository, which is independent from the sample project repository.

## Publishing

1. Push the Lab files to the configured Instruqt-connected repository.
2. Push the sample project files to `https://github.com/caretdev/iris-vscode-quickstart.git`.
3. Test the Lab with `instruqt lab test`.
