#!/bin/bash
# Claude Code Power Pack - macOS/Linux Installer
# Usage: curl -fsSL https://raw.githubusercontent.com/YOUR_USERNAME/claude-code-power-pack/main/install.sh | bash

set -e

INSTALL_DIR="$HOME/.claude/commands/pp"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOURCE_DIR="$SCRIPT_DIR/commands/pp"

echo ""
echo -e "\033[36mClaude Code Power Pack - Installer\033[0m"
echo -e "\033[36m====================================\033[0m"
echo ""

# Create install directory
mkdir -p "$INSTALL_DIR"

# Copy commands
count=0
for f in "$SOURCE_DIR"/*.md; do
    name=$(basename "$f" .md)
    cp "$f" "$INSTALL_DIR/"
    echo -e "  \033[32mInstalled /pp:$name\033[0m"
    count=$((count + 1))
done

echo ""
echo -e "\033[36m$count commands installed successfully!\033[0m"
echo ""
echo "Try it now — open Claude Code and type:"
echo -e "  \033[33m/pp:review path/to/your/file.py\033[0m"
echo -e "  \033[33m/pp:test path/to/your/file.py\033[0m"
echo -e "  \033[33m/pp:pr\033[0m"
echo ""
