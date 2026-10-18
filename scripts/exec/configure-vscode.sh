#!/bin/bash
set -e

# Minimal setup for the codercom/code-server container.
# The tutorial user installs extensions and configures the IRIS connection
# themselves, so this script only prepares the environment.

CODER_HOME=/home/coder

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
