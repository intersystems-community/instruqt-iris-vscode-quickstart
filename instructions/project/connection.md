# Connect VS Code to IRIS

Now that the project folder is open, let's configure the connection between VS Code and the IRIS server. The ObjectScript extension uses a project-level settings file so the connection is stored with the project.

## Open the project settings

In the Explorer sidebar, expand the `.vscode` folder and open `settings.json`.

If the `.vscode` folder does not exist yet, create it:

1. Right-click the project root in the Explorer.
2. Select **New Folder** and name it `.vscode`.
3. Inside `.vscode`, create a new file named `settings.json`.

## Add the IRIS connection

Paste the following into `.vscode/settings.json`:

```json
{
  "objectscript.conn": {
    "active": true,
    "host": "iris",
    "port": 52773,
    "ns": "USER",
    "username": "_SYSTEM",
    "password": "SYS",
    "https": false
  }
}
```

### Where:

- `host`: The hostname of the IRIS, in this lab it is `iris`.
- `port`: The default IRIS management port, `52773`.
- `ns`: The default namespace for the lab, `USER`.
- `username`/`password`: Default credentials for IRIS, `_SYSTEM` and `SYS`.


## Verify the connection

1. Save `settings.json` (`Ctrl+S` / `Cmd+S`).
2. Open the **InterSystems** view from the activity bar on the left-hand side.
3. In the lower-left Explorer panel, you should see the classes, routines and other files in the USER namespace.


If the connection is successful, the status bar at the bottom of VS Code shows the current namespace and server.

![VSCode_Connected.png](assets/VSCode_Connected.png)


Click **Check** to confirm the connection is configured.

<instruqt-task id="verify_connection"></instruqt-task>



