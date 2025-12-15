#!/bin/bash
set -e

# Temporary file for installer
TMP_SCRIPT=$(mktemp)

# Download main MariaDB installer from GitHub
curl -fsSL https://raw.githubusercontent.com/Caleb-ne1/mariadb-setup-linux/main/mariadb-installer.sh -o "$TMP_SCRIPT"

# Make it executable
chmod +x "$TMP_SCRIPT"

# Run the installer
bash "$TMP_SCRIPT"

# Cleanup
rm -f "$TMP_SCRIPT"
