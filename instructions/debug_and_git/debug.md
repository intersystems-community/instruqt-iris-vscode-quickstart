# Debug ObjectScript with Breakpoints

The InterSystems ObjectScript extension can debug server-side code directly from the editor — no `launch.json` is needed for a simple session.

## Set a breakpoint

Open `src/VSCodeQuickstart/Greeter.cls` and click in the left margin next to the line inside `Greet`:

```objectscript
set message = "Hello from VS Code, "_name_"!"
```



A red dot appears, indicating a breakpoint.

## Start debugging with CodeLens

Above the `Run` ClassMethod, click the **Debug** CodeLens.

The debugger starts immediately: it attaches to IRIS, invokes `##class(VSCodeQuickstart.Greeter).Run()`, and execution pauses at your breakpoint inside `Greet`.

In the **Run and Debug** sidebar you can see:

- **Variables** — local variables such as `name` and `message` at the moment the breakpoint was hit.
- **Watch** — expressions evaluated in the paused context.
- **Call Stack** — how execution reached `Greet` from `Run`.

## Change a variable and continue

Variables shown during a breakpoint are editable:

1. In the **Variables** section, find `name` (its current value is `"IRIS"`).
2. Double-click the value and change it to `Debugger`.
3. Press `F5` or click **Continue** on the debug toolbar.

![DebuggerChangedVariable.png](assets/DebuggerChangedVariable.png)

Execution resumes, the greeting is built with your new value, and the debug console shows the changed output:

![DebugConsole.png](assets/DebugConsole.png)

This is the key idea: with the ObjectScript debugger you can not only inspect but also modify live variables mid-execution.

Click **Check** once the debug session has completed.

<instruqt-task id="verify_debug"></instruqt-task>



