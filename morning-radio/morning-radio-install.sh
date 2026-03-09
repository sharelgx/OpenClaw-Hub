#!/bin/bash

# Morning Radio Skill - Installer
# Usage: ./install.sh

set -e

echo "🌅 Morning Radio Skill Installer"
echo "================================"
echo ""

# Check if running on macOS
if [[ "$(uname)" != "Darwin" ]]; then
  echo "❌ Error: This skill requires macOS"
  exit 1
fi

# Check if osascript is available
if ! command -v osascript &> /dev/null; then
  echo "❌ Error: osascript not found. This skill requires macOS."
  exit 1
fi

# Set paths
OPENCLAW_DIR="${OPENCLAW_DIR:-$HOME/.openclaw/workspace-feishu-corali}"
SKILL_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
INSTALL_DIR="$OPENCLAW_DIR/morning-radio"

echo "📦 Installing Morning Radio Skill..."
echo "   Skill dir: $SKILL_DIR"
echo "   Install to: $INSTALL_DIR"
echo ""

# Create directories
mkdir -p "$INSTALL_DIR/scripts"
mkdir -p "$INSTALL_DIR/bin"
mkdir -p "$OPENCLAW_DIR/morning_scripts"
mkdir -p "$HOME/Library/LaunchAgents"

# Copy files
echo "Copying files..."
cp "$SKILL_DIR/scripts/"*.scpt "$INSTALL_DIR/scripts/"
cp "$SKILL_DIR/bin/"*.sh "$INSTALL_DIR/bin/"
cp "$SKILL_DIR"/*.plist "$INSTALL_DIR/"

# Make executable
chmod +x "$INSTALL_DIR/bin/"*.sh
chmod +x "$INSTALL_DIR/scripts/"*.scpt

# Install launchd agents
echo ""
echo " Installing launchd agents..."
cp "$INSTALL_DIR/com.user.morning-alarm-music.plist" "$HOME/Library/LaunchAgents/"
cp "$INSTALL_DIR/com.user.morning-radio-generate.plist" "$HOME/Library/LaunchAgents/"

# Load agents
launchctl load "$HOME/Library/LaunchAgents/com.user.morning-alarm-music.plist" 2>/dev/null || true
launchctl load "$HOME/Library/LaunchAgents/com.user.morning-radio-generate.plist" 2>/dev/null || true

echo ""
echo "✅ Installation complete!"
echo ""
echo "Next steps:"
echo "1. Test manual playback:"
echo "   osascript $INSTALL_DIR/scripts/play_morning_radio_smart.scpt"
echo ""
echo "2. Generate tomorrow's script:"
echo "   $INSTALL_DIR/bin/generate_daily_script.sh"
echo ""
echo "3. Approve it:"
echo "   $INSTALL_DIR/bin/approve_script.sh \$(date -v+1d +%Y-%m-%d)"
echo ""
echo "4. Check agents:"
echo "   launchctl list | grep morning"
echo ""
echo "Enjoy your smart morning radio! 🌅"
