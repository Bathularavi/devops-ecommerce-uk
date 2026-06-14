#!/bin/bash
# Script: setup-permissions.sh
# Purpose: Ensure correct file permissions for security
# Run this after cloning the repository

set -e  # Exit on any error

echo "Setting up file permissions..."

# SSH keys
if [ -d "$HOME/.ssh" ]; then
    chmod 700 "$HOME/.ssh"
    find "$HOME/.ssh" -name "*.pub" -exec chmod 644 {} \;
    find "$HOME/.ssh" -not -name "*.pub" -not -name "authorized_keys" -exec chmod 600 {} \;
    echo "✓ SSH key permissions set"
fi

# Make all scripts executable
find ./scripts -name "*.sh" -exec chmod +x {} \;
echo "✓ Scripts made executable"

# Sensitive files — ensure not world-readable
find . -name "*.env" -exec chmod 600 {} \; 2>/dev/null || true
find . -name "secrets*" -exec chmod 600 {} \; 2>/dev/null || true

echo "✓ Permission setup complete"
