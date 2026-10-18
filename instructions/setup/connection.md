# Connect VS Code: to IRIS

The InterSystems ObjectScript extension talks to an IRIS server through a connection definition called `objectscript.conn`.

## Open User Settings

Open the VS Code: Command Palette (`Ctrl+Shift+P` or `Cmd+Shift+P`) and run:

```text
Preferences: Open User Settings (JSON)
```

## Add the IRIS connection

Add the following block to your `settings.json`:

```json
"objectscript.conn": {
  "active": true,
  "host": "iris",
  "port": 52773,
  "ns": "USER",
  "username": "_SYSTEM",
  "password": "SYS",
  "https": false
}
```

## Verify the connection

1. Save `settings.json` (`Ctrl+S` / `Cmd+S`).
2. Open the **InterSystems** view from the activity bar.
3. Expand the server tree. You should see the `USER` namespace.
4. Click the `USER` namespace. VS Code: will connect and show the server-side file system.

If the connection is successful, the status bar at the bottom of VS Code: shows the current namespace and server.

Click **Check** to confirm the connection is configured.

<instruqt-task id="verify_connection"></instruqt-task>
