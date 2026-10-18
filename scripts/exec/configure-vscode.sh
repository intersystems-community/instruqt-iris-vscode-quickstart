#!/bin/bash
set -e

# Working directory for the tutorial project.
mkdir -p /opt/intersystems
chown -R coder:coder /opt/intersystems
chmod gu+s /opt/intersystems

# Make the VS Code: terminal open as the coder user.
cat <<'SHELL' > /root/coder
#!/bin/bash
su - coder -s /bin/bash
SHELL
chmod +x /root/coder

# Default directory for new terminals.
echo 'cd /opt/intersystems' >> /home/coder/.bashrc

# Pre-configure the InterSystems ObjectScript connection and SQLTools.
SETTINGS_FILE=/home/coder/.local/share/code-server/User/settings.json
mkdir -p "$(dirname "$SETTINGS_FILE")"

if [ ! -f "$SETTINGS_FILE" ]; then
  echo '{}' > "$SETTINGS_FILE"
fi

cat <<'EOF' | jq -s '.[0] + .[1]' "$SETTINGS_FILE" - > "$SETTINGS_FILE.tmp"
{
  "terminal.integrated.defaultProfile.linux": "bash",
  "terminal.integrated.profiles.linux": {
    "bash": {
      "path": "/root/coder",
      "icon": "terminal-bash"
    }
  },
  "objectscript.conn": {
    "active": true,
    "host": "iris",
    "port": 52773,
    "ns": "USER",
    "username": "_SYSTEM",
    "password": "SYS",
    "https": false
  },
  "sqltools.autoConnectTo": ["IRIS"],
  "sqltools.autoOpenSessionFiles": true,
  "sqltools.connections": [
    {
      "namespace": "USER",
      "connectionMethod": "Server and Port",
      "showSystem": false,
      "previewLimit": 50,
      "server": "iris",
      "port": 52773,
      "askForPassword": false,
      "driver": "InterSystems IRIS",
      "name": "IRIS",
      "username": "_SYSTEM",
      "password": "SYS"
    }
  ],
  "sqltools.useNodeRuntime": true
}
EOF

mv "$SETTINGS_FILE.tmp" "$SETTINGS_FILE"
chown coder:coder "$SETTINGS_FILE"

# Configure git identity so the user can commit later.
su - coder <<'GIT'
git config --global user.email "developer@example.com"
git config --global user.name "IRIS Developer"
GIT

# Trust GitHub host key so the clone step succeeds without prompting.
su - coder <<'KNOWN_HOSTS'
mkdir -p ~/.ssh
ssh-keyscan -t rsa github.com >> ~/.ssh/known_hosts 2>/dev/null || true
KNOWN_HOSTS
