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

## Sample project repository

The tutorial instructs learners to clone a separate, minimal ObjectScript project:

```text
https://github.com/intersystems-community/iris-vscode-quickstart.git
```

The sample project is maintained as an independent Git repository and is not tracked by this Lab repository. A local checkout may be kept in `files/sample-project/`, which is excluded by `.gitignore`.

The Lab definition files (this directory) are synced to the Instruqt-connected repository.

## Publishing

1. Push sample project changes from its repository to `https://github.com/intersystems-community/iris-vscode-quickstart.git`.
2. Push the Lab files to the configured Instruqt-connected repository.
3. Test the Lab with `instruqt lab test`.
