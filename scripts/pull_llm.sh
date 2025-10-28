#!/usr/bin/env bash
set -euo pipefail
MODEL="${1:-phi3:mini}"
if ! command -v ollama >/dev/null 2>&1; then
  echo "Ollama not found. Install and start it first."; exit 1
fi
echo "Pulling $MODEL ..."
ollama pull "$MODEL"
echo "✅ Model available locally."
