#!/usr/bin/env bash
set -euo pipefail
OS=$(uname -s || echo "")
case "$OS" in
  Darwin)
    if ! command -v brew >/dev/null 2>&1; then echo "Install Homebrew first: https://brew.sh"; exit 1; fi
    brew install --cask ollama ;;
  Linux)
    curl -fsSL https://ollama.com/install.sh | sh ;;
  MINGW*|MSYS*|CYGWIN*)
    echo "On Windows, install Ollama from https://ollama.com/download and run 'ollama serve'."
    ;;
  *)
    echo "Unsupported OS ($OS). Install Ollama manually: https://ollama.com"
    ;;
esac
echo "✅ Ollama install step complete."
