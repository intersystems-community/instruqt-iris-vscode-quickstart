# Connect VS Code: to IRIS

The InterSystems ObjectScript extension talks to an IRIS server through a connection definition called `objectscript.conn`.

## Check the connection settings

This lab has already configured the connection for you. Open the VS Code: Command Palette (`Ctrl+Shift+P` or `Cmd+Shift+P`) and run:

```text
Preferences: Open User Settings (JSON)
```

You should see a block similar to:

```json
"objectscript.conn": {
  "active": true,
  "host": "iris",
  "port": 52773,
  "ns": "USER",
  "username": "tech",
  "password": "demo"
}
```

## Test the connection

1. Open the **InterSystems** view from the activity bar.
2. Expand the server tree. You should see the `USER` namespace.
3. Click the `USER` namespace. VS Code: will connect and show the server-side file system.

If the connection is successful, the status bar at the bottom shows the current namespace and server.

Click **Check** to confirm the connection is configured.

<instruqt-task id="verify_connection"></instruqt-task>
