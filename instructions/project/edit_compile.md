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
set message = "Hello from VS Code:, "_name_"!"
```

Save the file (`Ctrl+S` / `Cmd+S`).

## Compile the class

Right-click on `Greeter.cls` in the Explorer and select **Compile**. You can also run:

```text
ObjectScript: Compile
```

from the Command Palette.

Watch the status bar at the bottom of VS Code:. You should see a message confirming that the class compiled successfully. If there is a syntax error, the Problems panel will show the details.

Click **Check** to verify the class was edited and compiled.

<instruqt-task id="verify_compile"></instruqt-task>
