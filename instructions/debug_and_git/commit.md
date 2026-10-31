# Commit Changes with Git

The final step is to save your work in Git.

## Stage the changed file

In VS Code, open the **Source Control** view from the activity bar (or press `Ctrl+Shift+G` / `Cmd+Shift+G`).

You should see `Greeter.cls` listed under **Changes**. Hover over the file and click the **+** icon to stage it.

## Write a commit message

Enter a message in the message box at the top of the Source Control view, for example:

```text
Updated greeting message
```

Click the **Commit** checkmark icon, or press `Ctrl+Enter` / `Cmd+Enter`.

## Verify the commit

Open the integrated terminal (Ctrl+Shift+C/Cmd+Shift+C) and run:

```bash
git log --oneline
```

You should see your commit at the top of the history.

> **Note:** This lab runs in an ephemeral sandbox. The commit exists only during your session and is not pushed to a remote repository. In a real project you would run `git push` next.

Click **Check** once the commit is created.

<instruqt-task id="verify_commit"></instruqt-task>
