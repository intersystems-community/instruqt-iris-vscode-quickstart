#!/bin/bash
set -e

# The codercom/code-server image runs as the 'coder' user.
CODER_HOME=/home/coder
SETTINGS_DIR=$CODER_HOME/.local/share/code-server/User
SETTINGS_FILE=$SETTINGS_DIR/settings.json

mkdir -p "$SETTINGS_DIR"
chown -R coder:coder "$SETTINGS_DIR"

# Prepare the working directory for the tutorial project.
mkdir -p /opt/intersystems
chown -R coder:coder /opt/intersystems
chmod gu+s /opt/intersystems

# Make the VS Code: integrated terminal open as the coder user.
cat <<'SHELL' > /root/coder
#!/bin/bash
su - coder -s /bin/bash
SHELL
chmod +x /root/coder

# Default directory for new terminals.
echo 'cd /opt/intersystems' >> "$CODER_HOME/.bashrc"

# Install the core InterSystems extensions.
# Run as the coder user so extensions land in the correct profile.
su - coder <<'EOF'
export PATH="/usr/bin:/bin:$PATH"
code-server --install-extension intersystems-community.vscode-objectscript --force
code-server --install-extension intersystems-community.servermanager --force
code-server --install-extension intersystems.language-server --force
EOF

# Pre-configure the InterSystems ObjectScript connection and SQLTools.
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
