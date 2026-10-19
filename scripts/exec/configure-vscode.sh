#!/bin/bash
set -e

# Minimal setup for the codercom/code-server container.
# The tutorial user installs extensions and configures the IRIS connection
# themselves, so this script only prepares the environment.

# Prepare the working directory for the tutorial project.
mkdir -p /opt/intersystems
chown -R coder:coder /opt/intersystems
chmod gu+s /opt/intersystems

# Create all code-server state as coder so extension installation remains writable.
su - coder -s /bin/bash <<'CODER'
set -e

CODE_SERVER_DATA_DIR=$HOME/.local/share/code-server
SETTINGS_DIR=$CODE_SERVER_DATA_DIR/User
SETTINGS_FILE=$SETTINGS_DIR/settings.json
EXTENSIONS_DIR=$CODE_SERVER_DATA_DIR/extensions

mkdir -p "$SETTINGS_DIR" "$EXTENSIONS_DIR"
if [ ! -f "$EXTENSIONS_DIR/extensions.json" ]; then
  printf '[]\n' > "$EXTENSIONS_DIR/extensions.json"
fi

cat <<'JSON' > "$SETTINGS_FILE"
{
  "git.defaultCloneDirectory": "/opt/intersystems",
  "terminal.integrated.defaultProfile.linux": "bash",
  "terminal.integrated.profiles.linux": {
    "bash": {
      "path": "/bin/bash",
      "icon": "terminal-bash"
    }
  },
  "chat.disableAIFeatures": true
}
JSON

if ! grep -qxF 'cd /opt/intersystems' "$HOME/.bashrc"; then
  echo 'cd /opt/intersystems' >> "$HOME/.bashrc"
fi

git config --global user.email "developer@example.com"
git config --global user.name "IRIS Developer"

mkdir -p "$HOME/.ssh"
ssh-keyscan -t rsa github.com >> "$HOME/.ssh/known_hosts" 2>/dev/null || true
CODER
