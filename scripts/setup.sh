#!/usr/bin/env bash
set -euo pipefail

echo "Setting up EA Assistant project..."

# Create virtual environment if missing
if [ ! -d "server/venv" ]; then
  echo "Creating Python virtual environment..."
  python3 -m venv server/venv || python -m venv server/venv
fi

# Activate (Windows uses Scripts/, Unix uses bin/)
if [ -f "server/venv/bin/activate" ]; then
  # Linux / macOS
  # shellcheck disable=SC1091
  source server/venv/bin/activate
elif [ -f "server/venv/Scripts/activate" ]; then
  # Windows (Git Bash / PowerShell)
  # shellcheck disable=SC1091
  source server/venv/Scripts/activate
else
  echo "❌ Could not find virtualenv activation script."
  exit 1
fi

echo "Installing Python dependencies..."
pip install --upgrade pip
pip install -r server/requirements.txt

echo "✅ Python environment ready."
