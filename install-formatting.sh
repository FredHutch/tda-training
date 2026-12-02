#!/bin/bash

# One-command installer for Zed HTML/Jinja template formatting
# This script installs project-local djLint and configures format-on-save.

set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"

echo "🚀 Installing complete Zed HTML/Jinja formatting setup..."
echo ""

# Function to check if a command exists
command_exists() {
    command -v "$1" >/dev/null 2>&1
}

# Check if we're in the right directory
if [ ! -f "config.toml" ]; then
    echo "❌ Error: Please run this script from the project root directory"
    exit 1
fi

# Step 1: Check uv without installing software outside the project.
echo "📦 Step 1: Checking uv..."
if ! command_exists uv; then
    echo "❌ Install uv first: https://docs.astral.sh/uv/getting-started/installation/"
    echo "   On macOS: brew install uv"
    echo "   Then re-run this script."
    exit 1
else
    echo "✅ uv already installed"
fi

# Step 2: Install djLint with uv
echo ""
echo "🐍 Step 2: Installing djLint..."
uv sync --locked --group formatting
echo "✅ djLint installed in the project .venv"

# Step 3: Run the Zed setup
echo ""
echo "⚙️ Step 3: Configuring Zed editor settings..."
if [ -f "setup-zed-formatting.sh" ]; then
    bash ./setup-zed-formatting.sh
else
    echo "❌ setup-zed-formatting.sh not found. Please ensure all files are present."
    exit 1
fi

echo ""
echo "🎯 Installation complete!"
echo ""
echo "📋 What was installed/configured:"
echo "   ✅ uv package manager"
echo "   ✅ djLint formatter (managed by uv)"
echo "   ✅ Zed project settings for format-on-save"
echo "   ✅ djLint wrapper script for Zed integration"
echo "   ✅ Template formatting configuration"
echo ""
echo "🚀 Next steps:"
echo "   1. Open this project in Zed editor"
echo "   2. Edit any HTML file in templates/"
echo "   3. Save the file (Cmd/Ctrl+S)"
echo "   4. Watch automatic formatting happen!"
echo ""
echo "💡 Useful commands:"
echo "   uv sync --locked --group formatting"
echo "   uv run --locked --group formatting djlint --version"
echo "   uv run --locked --group formatting python scripts/test-tooling.py"
echo ""
echo "🎉 Happy formatting in Zed!"
