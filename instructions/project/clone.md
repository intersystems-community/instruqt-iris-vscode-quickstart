# Clone the Sample Project from GitHub

Now that VS Code: is connected to IRIS, let's pull a small sample project from GitHub.

## Open a terminal in VS Code:

1. In VS Code:, select **Terminal → New Terminal**.
2. Make sure the terminal opens in `/opt/intersystems`.

## Clone the repository

Run the following command in the terminal:

```bash
git clone https://github.com/intersystems-community/iris-vscode-quickstart.git
```

This creates a folder named `iris-vscode-quickstart` with a simple ObjectScript project.

## Open the project

1. In VS Code:, select **File → Open Folder...**.
2. Navigate to `/opt/intersystems/iris-vscode-quickstart` and open it.
3. If VS Code: asks whether to trust the authors of the files in the folder, click **Yes, I trust the authors**.

You should now see the project files in the Explorer sidebar, including:

- `src/VSCodeQuickstart/Greeter.cls` — the sample class we will edit.
- `iris-vscode-quickstart.code-workspace` — the workspace file.

Click **Check** once the project is cloned and open.

<instruqt-task id="verify_clone"></instruqt-task>
