#!/usr/bin/env bash
set -euo pipefail
echo "Note: Start Ollama locally first: 'ollama serve' in another terminal."
echo "Then pull the model: 'bash scripts/pull_llm.sh phi3:mini'"
docker compose up --build
