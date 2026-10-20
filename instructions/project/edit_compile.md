# Edit and Compile ObjectScript Code

Let's make a small change to the sample class and compile it directly from VS Code:.

## Open the sample class

In the Explorer sidebar, open:

```text
src/VSCodeQuickstart/Greeter.cls
```

You will see a class with a `Greet` method:

```objectscript
ClassMethod Greet(name As %String = "World") As %String
{
    set message = "Hello, "_name_"!"
    return message
}
```

## Make a change

Change the greeting message. For example:

```objectscript
set message = "Hello from VS Code, "_name_"!"
```

Save the file (`Ctrl+S` / `Cmd+S`), then click **Check** to verify the edit.

<instruqt-task id="verify_edit"></instruqt-task>

## Compile the class

When the ObjectScript extension has an active connection to IRIS, saving the class is enough — VS Code automatically compiles it on the server.

While compiling, VS Code briefly shows a notification. If compilation succeeds, the notification simply confirms it; if there is an error, a message describing the failure is displayed.

For the full compiler output:

1. Open the **Output** panel at the bottom of VS Code (**View → Output** if it is hidden).
2. Select **ObjectScript** from the source dropdown in the top-right of the panel.

The Output panel shows all compilation messages and any errors returned by IRIS.

Click **Check** to verify that the class exists in the IRIS USER namespace after compilation.

<instruqt-task id="verify_compile"></instruqt-task>
