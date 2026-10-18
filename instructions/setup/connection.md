# Connect VS Code: to IRIS

Now let's configure the connection between VS Code: and the IRIS server.

## Install the InterSystems Server Manager (if not already installed)

If you installed the **InterSystems ObjectScript Extension Pack**, the Server Manager is already included. Otherwise, install **InterSystems Server Manager** from the Extensions view.

## Open the Server Manager

1. Click the **InterSystems** icon in the activity bar on the left.
2. Click the **+** icon to add a new server.

## Add the IRIS server

Fill in the server details:

| Field | Value |
|---|---|
| Name | `IRIS` |
| Host | `iris` |
| Port | `52773` |
| Web server | `http` |

## Connect to the USER namespace

1. Expand the new `IRIS` server in the Server Manager tree.
2. Right-click the `USER` namespace and select **Connect**.
3. When prompted, enter the credentials:
   - **Username:** `_SYSTEM`
   - **Password:** `SYS`

Alternatively, you can configure the connection directly in `settings.json` by opening the Command Palette (`Ctrl+Shift+P` / `Cmd+Shift+P`) and running **Preferences: Open User Settings (JSON)**, then adding:

```json
"objectscript.conn": {
  "active": true,
  "host": "iris",
  "port": 52773,
  "ns": "USER",
  "username": "_SYSTEM",
  "password": "SYS"
}
```

If the connection is successful, the status bar at the bottom of VS Code: shows the current namespace and server.

Click **Check** to confirm the connection is configured.

<instruqt-task id="verify_connection"></instruqt-task>
