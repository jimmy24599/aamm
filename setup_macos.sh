#!/bin/bash

# Quick Setup Script for Building Octopus on macOS
# Run this script to check prerequisites and guide you through setup

set -e

echo "=========================================="
echo "Octopus App - macOS Build Setup"
echo "=========================================="
echo ""

# Check for Homebrew
if ! command -v brew &> /dev/null; then
    echo "❌ Homebrew not found. Installing..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
else
    echo "✅ Homebrew installed"
fi

# Check for Xcode Command Line Tools
if xcode-select -p &> /dev/null; then
    echo "✅ Xcode Command Line Tools installed"
else
    echo "❌ Xcode Command Line Tools not found. Installing..."
    xcode-select --install
    echo "Please complete the Xcode installation and run this script again."
    exit 1
fi

# Install build dependencies
echo ""
echo "Installing build dependencies..."
brew install cmake pkg-config git doxygen nasm yasm || true

# Install Python dependencies
echo ""
echo "Installing Python dependencies..."
if [[ $(uname -m) == "arm64" ]]; then
    /opt/homebrew/bin/python3 -m pip install --user pystache six graphviz || true
else
    python3 -m pip install --user pystache six graphviz || true
fi

# Check for Qt6
echo ""
echo "Checking for Qt6..."
if [ -d "$HOME/Qt" ]; then
    QT6_PATH=$(find "$HOME/Qt" -name "Qt6Config.cmake" -type f 2>/dev/null | head -1)
    if [ -n "$QT6_PATH" ]; then
        QT6_DIR=$(dirname "$QT6_PATH")
        echo "✅ Qt6 found at: $QT6_DIR"
        echo ""
        echo "Add these to your ~/.zshrc or ~/.bash_profile:"
        echo "export Qt6_DIR=\"$QT6_DIR\""
        QT6_BIN=$(dirname "$QT6_DIR")/bin
        if [ -d "$QT6_BIN" ]; then
            echo "export PATH=\"$QT6_BIN:\$PATH\""
        fi
    else
        echo "❌ Qt6 not found. Please install Qt 6.10.0 or newer."
        echo "   Download from: https://www.qt.io/download"
        echo "   Or use: pip3 install aqtinstall && aqt install-qt mac desktop 6.10.0"
    fi
else
    echo "❌ Qt6 not found. Please install Qt 6.10.0 or newer."
    echo "   Download from: https://www.qt.io/download"
    echo "   Or use: pip3 install aqtinstall && aqt install-qt mac desktop 6.10.0"
fi

echo ""
echo "=========================================="
echo "Setup Complete!"
echo "=========================================="
echo ""
echo "Next steps:"
echo "1. Install Qt6 if not already installed"
echo "2. Add Qt6 environment variables to your shell config"
echo "3. Run: source ~/.zshrc (or ~/.bash_profile)"
echo "4. Follow the build instructions in BUILD_MACOS.md"
echo ""

