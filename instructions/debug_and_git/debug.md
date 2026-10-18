# Debug ObjectScript with Breakpoints

The InterSystems ObjectScript extension supports debugging directly from VS Code:.

## Create a debug configuration

1. Switch to the **Run and Debug** view in the activity bar (or press `Ctrl+Shift+D` / `Cmd+Shift+D`).
2. Click **create a launch.json file**.
3. Select **ObjectScript Debug** when prompted.

A `.vscode/launch.json` file is created. It should look similar to:

```json
{
  "version": "0.2.0",
  "configurations": [
    {
      "type": "objectscript",
      "request": "launch",
      "name": "ObjectScript Debug",
      "program": "##class(VSCodeQuickstart.Greeter).Run()"
    }
  ]
}
```

## Set a breakpoint

Open `src/VSCodeQuickstart/Greeter.cls` and click in the left margin next to the line:

```objectscript
set message = "Hello from VS Code:, "_name_"!"
```

A red dot appears, indicating a breakpoint.

## Start debugging

Press `F5` or click the green **Run and Debug** button.

The debugger attaches to IRIS and runs the `Run` method. Execution pauses at your breakpoint. In the **Run and Debug** sidebar you can inspect:

- **Variables** — local variables such as `name` and `message`.
- **Watch** — add expressions to watch while stepping.
- **Call Stack** — see how the code reached the current line.

Press `F10` to step over the next line and `F5` to continue.

Click **Check** after you have created the debug configuration.

<instruqt-task id="verify_debug"></instruqt-task>
