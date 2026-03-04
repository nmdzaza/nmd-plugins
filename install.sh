#!/bin/bash
# NMD Plugins Installer
# Usage:
#   Install all:        curl -sSL https://raw.githubusercontent.com/nmdzaza/nmd-plugins/main/install.sh | bash
#   Install one:        curl -sSL https://raw.githubusercontent.com/nmdzaza/nmd-plugins/main/install.sh | bash -s social
#   Install car sales:  curl -sSL https://raw.githubusercontent.com/nmdzaza/nmd-plugins/main/install.sh | bash -s car-sales-suite

set -e

REPO="https://github.com/nmdzaza/nmd-plugins.git"
TMP_DIR=$(mktemp -d)
SKILLS_DIR="$HOME/.claude/skills"
PLUGIN="$1"

echo ""
echo "  NMD Plugins Installer"
echo "  nmdzaza.github.io/nmd-newsletters"
echo ""

# Create skills directory if it doesn't exist
mkdir -p "$SKILLS_DIR"

# Clone the repo
echo "→ Downloading NMD plugins..."
git clone --quiet "$REPO" "$TMP_DIR/nmd-plugins"

install_plugin() {
  local name="$1"
  local src="$TMP_DIR/nmd-plugins/$name/skills"
  if [ -d "$src" ]; then
    cp -r "$src/"* "$SKILLS_DIR/"
    echo "✅ $name installed"
  else
    echo "❌ Plugin '$name' not found"
  fi
}

if [ -z "$PLUGIN" ]; then
  echo "→ Installing all plugins..."
  install_plugin "social"
  install_plugin "car-sales-suite"
else
  install_plugin "$PLUGIN"
fi

# Cleanup
rm -rf "$TMP_DIR"

echo ""
echo "Done! Open Claude Code and run:"
echo "  /social-setup        ← set up social suite"
echo "  /dealer-onboarding   ← set up car sales suite"
echo ""
echo "Questions? t.me/+pmgwMuufQ7cyNWEx"
echo ""
