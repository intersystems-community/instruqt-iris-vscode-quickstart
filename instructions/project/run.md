# Run Code from VS Code

You can run ObjectScript methods without leaving VS Code by using the terminal provided by the ObjectScript extension.

## Open an ObjectScript terminal

1. Open the Command Palette with `Ctrl+Shift+P` / `Cmd+Shift+P`.
2. Run **ObjectScript: Launch Lite Terminal**.

A terminal connected to the IRIS `USER` namespace opens in the bottom panel. Wait until you see the `USER>` prompt.

## Copy the method invocation

1. Open `src/VSCodeQuickstart/Greeter.cls` if it is not already open.
2. Find the `Run` ClassMethod.
3. Click the **Copy Invocation** CodeLens displayed above the method.

VS Code copies the following invocation to the clipboard:

```objectscript
##class(VSCodeQuickstart.Greeter).Run()
```

## Run the method

At the `USER>` prompt in the Lite Terminal:

1. Type `do` followed by a space.
2. Paste the copied invocation.
3. Press **Enter**.

The complete command should look like this:

```objectscript
do ##class(VSCodeQuickstart.Greeter).Run()
```

The terminal displays the greeting returned by the edited code, for example:

```text
Hello from VS Code, IRIS!
```

Click **Check** once the command has completed and the greeting is visible.

<instruqt-task id="verify_run"></instruqt-task>
