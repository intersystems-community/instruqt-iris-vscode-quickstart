# Clone the Sample Project from GitHub

Now that the InterSystems extensions are installed, let's clone a small sample project from GitHub. You will configure its IRIS connection on the next page.

## Clone the repository with VS Code

1. On the VS Code **Welcome** page, click **Clone Git Repository...**.
   - If the Welcome page is not visible, open the Command Palette with `Ctrl+Shift+P` / `Cmd+Shift+P` and run **Git: Clone**.
2. Enter the repository URL:

   ```text
   https://github.com/intersystems-community/iris-vscode-quickstart.git
   ```

3. When VS Code asks where to place the repository, select `/opt/intersystems` as the destination folder.
4. After cloning finishes, click **Open** when VS Code asks whether to open the cloned repository.
5. If VS Code asks whether you trust the authors of the files in the folder, click **Yes, I trust the authors**.

VS Code opens `/opt/intersystems/iris-vscode-quickstart`, containing the simple ObjectScript project.

You should now see `src/VSCodeQuickstart/Greeter.cls`, the sample class we will edit, in the Explorer sidebar.

Click **Check** once the project is cloned and open.

<instruqt-task id="verify_clone"></instruqt-task>
