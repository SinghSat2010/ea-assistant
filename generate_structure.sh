#!/usr/bin/env bash
set -euo pipefail

# Enterprise Architecture Assistant (MCP) - Scaffold Generator (Windows-friendly)

PROJECT_ROOT="${PROJECT_ROOT:-.}"

print_header() { echo -e "\n===== $* =====\n"; }
print_success() { echo -e "✅ $*"; }

mkdir -p "$PROJECT_ROOT"/{server/mcp_server/{handlers,services,utils},clients/web-app,config,scripts,logs,data/chroma,.github/ISSUE_TEMPLATE}

# --- Minimal web app (works on Windows/macOS/Linux) ---
mkdir -p "$PROJECT_ROOT/clients/web-app"

# package.json
cat > "$PROJECT_ROOT/clients/web-app/package.json" << 'EOF'
{
  "name": "ea-assistant-web",
  "version": "0.0.1",
  "private": true,
  "scripts": {
    "start": "node server.js"
  },
  "dependencies": {
    "express": "^4.19.2"
  }
}
EOF

# simple express server
cat > "$PROJECT_ROOT/clients/web-app/server.js" << 'EOF'
const express = require('express');
const path = require('path');
const app = express();
const PORT = process.env.PORT || 3000;

app.get('/health', (_req, res) => res.send('ok'));
app.use(express.static(path.join(__dirname)));

app.listen(PORT, '0.0.0.0', () => {
  console.log(`EA Assistant web running on :${PORT}`);
});
EOF

# placeholder UI
cat > "$PROJECT_ROOT/clients/web-app/index.html" << 'EOF'
<!doctype html>
<html lang="en">
  <head>
    <meta charset="utf-8" />
    <title>EA Assistant (MCP)</title>
    <meta name="viewport" content="width=device-width,initial-scale=1" />
    <style>body{font-family:system-ui,Segoe UI,Arial;margin:40px}code{background:#f4f4f4;padding:2px 4px;border-radius:4px}</style>
  </head>
  <body>
    <h1>EA Assistant (MCP)</h1>
    <p>Web placeholder is up. Health: <code>/health</code></p>
  </body>
</html>
EOF


# GitHub Templates
cat > "$PROJECT_ROOT/.github/ISSUE_TEMPLATE/bug_report.md" << 'EOF'
---
name: Bug Report
about: Report a bug in the EA Assistant
title: "[Bug]: "
labels: bug
assignees: ""
---

## Describe the bug
A clear and concise description of what the bug is.

## To Reproduce
Steps to reproduce the behavior:
1. ...
2. ...
3. ...

## Expected behavior
What you expected to happen.

## Screenshots / Logs
<details><summary>Show logs</summary>

```
(paste any relevant logs / stack traces)
```
</details>

## Environment
- OS: [e.g. Windows 11, macOS 14.5, Ubuntu 22.04]
- EA MCP Server: commit/branch
- Web App: version
- Chroma: version/endpoint
- LLM: Ollama, model & quant
- Config: dev / prod

## Additional context
Anything else helpful.
EOF

cat > "$PROJECT_ROOT/.github/ISSUE_TEMPLATE/feature_request.md" << 'EOF'
---
name: Feature Request
about: Suggest an idea for the EA Assistant
title: "[Feature]: "
labels: enhancement
assignees: ""
---

## Summary
What would you like to see?

## Motivation / Use case
Who benefits and how?

## Proposed solution
If relevant, reference MCP tools/resources/prompts to change.

## Alternatives considered
...

## Additional context
...
EOF

cat > "$PROJECT_ROOT/.github/PULL_REQUEST_TEMPLATE.md" << 'EOF'
## Summary
Describe the change and the problem it solves.

## Type of change
- [ ] Bug fix
- [ ] New feature
- [ ] Breaking change
- [ ] Docs
- [ ] CI/CD

## Related issues
Closes #

## Testing
- [ ] Unit
- [ ] Integration
- [ ] Manual

## Checklist
- [ ] Linted / formatted
- [ ] Tests updated
- [ ] Docs updated
EOF

# Repo Hygiene
cat > "$PROJECT_ROOT/CODE_OF_CONDUCT.md" << 'EOF'
# Contributor Covenant Code of Conduct
This project follows the Contributor Covenant Code of Conduct.
EOF

cat > "$PROJECT_ROOT/CONTRIBUTING.md" << 'EOF'
# Contributing

1. Create a topic branch from `develop`.
2. Run `bash scripts/lint.sh` and `bash scripts/run-tests.sh`.
3. Submit a PR with context and screenshots/logs where relevant.

## Dev Quick Start
- `bash scripts/setup.sh`
- `bash scripts/dev-server.sh`
EOF

cat > "$PROJECT_ROOT/SECURITY.md" << 'EOF'
# Security Policy

- Report vulnerabilities via private channel (security@yourdomain).
- Do not open public issues for sensitive reports.
- See config/ and docs/ for guidance on secrets (.env) handling, TLS, and RBAC.
EOF

# .gitignore
cat > "$PROJECT_ROOT/.gitignore" << 'EOF'
# General
.DS_Store
.env
*.log
__pycache__/
*.pyc
.vscode/
.idea/

# Python
server/venv/
clients/chatbot/venv/
clients/cli/venv/

# Node
clients/web-app/node_modules/
clients/web-app/build/
EOF

# README (if missing)
if [ ! -f "$PROJECT_ROOT/README.md" ]; then
cat > "$PROJECT_ROOT/README.md" << 'EOF'
# Enterprise Architecture Assistant (MCP)

MCP-based EA Assistant exposing EA knowledge via tools/resources/prompts and clients (Web, Chatbot, CLI).

- MCP Server (Python) → Chroma Vector DB
- Clients: Web, Chatbot, CLI
- Deployment: Docker/K8s/Terraform

This scaffold is CPU-only and uses a free local API (Ollama).
EOF
fi

# Server requirements & env
cat > "$PROJECT_ROOT/server/requirements.txt" << 'EOF'
pydantic>=2
python-dotenv>=1
httpx>=0.27
uvloop>=0.20; platform_system!="Windows"
chromadb>=0.5
pytest>=8
pytest-asyncio>=0.23
pytest-cov>=5
black>=24
isort>=5.13
flake8>=7
mypy>=1.11
python-json-logger>=2
EOF

cat > "$PROJECT_ROOT/server/.env.example" << 'EOF'
# Server
MCP_SERVER_HOST=0.0.0.0
MCP_SERVER_PORT=8000
MCP_SERVER_DEBUG=false

# Vector DB
CHROMA_URL=http://localhost:8001
CHROMA_API_KEY=

# Auth
AUTH_ENABLED=false
AUTH_SECRET=
API_KEY=

# LLM Provider (cpu-only local by default)
LLM_PROVIDER=ollama
OLLAMA_HOST=http://localhost:11434
OLLAMA_MODEL=phi3:mini

# (Optional) Embeddings
EMBEDDINGS_PROVIDER=none
EOF

if [ ! -f "$PROJECT_ROOT/server/.env" ]; then
  cp "$PROJECT_ROOT/server/.env.example" "$PROJECT_ROOT/server/.env"
fi

# LLM client / services
cat > "$PROJECT_ROOT/server/mcp_server/utils/llm_client.py" << 'EOF'
import os
import httpx
from typing import AsyncGenerator

OLLAMA_HOST = os.getenv("OLLAMA_HOST", "http://localhost:11434")
OLLAMA_MODEL = os.getenv("OLLAMA_MODEL", "phi3:mini")

async def complete(prompt: str, system: str | None = None, temperature: float = 0.2, max_tokens: int = 512) -> str:
    payload = {
        "model": OLLAMA_MODEL,
        "prompt": (f"<<SYS>>{system}<<SYS>>\n\n{prompt}" if system else prompt),
        "options": {"temperature": temperature},
        "stream": False,
    }
    async with httpx.AsyncClient(timeout=120) as client:
        r = await client.post(f"{OLLAMA_HOST}/api/generate", json=payload)
        r.raise_for_status()
        data = r.json()
        return data.get("response", "").strip()

async def stream(prompt: str, system: str | None = None, temperature: float = 0.2) -> AsyncGenerator[str, None]:
    payload = {
        "model": OLLAMA_MODEL,
        "prompt": (f"<<SYS>>{system}<<SYS>>\n\n{prompt}" if system else prompt),
        "options": {"temperature": temperature},
        "stream": True,
    }
    async with httpx.AsyncClient(timeout=None) as client:
        async with client.stream("POST", f"{OLLAMA_HOST}/api/generate", json=payload) as r:
            r.raise_for_status()
            async for line in r.aiter_lines():
                if not line:
                    continue
                try:
                    import json as _json
                    chunk = _json.loads(line)
                except Exception:
                    continue
                token = chunk.get("response")
                if token:
                    yield token
EOF

cat > "$PROJECT_ROOT/server/mcp_server/services/llm_service.py" << 'EOF'
from mcp_server.utils.llm_client import complete

async def answer(prompt: str, system: str | None = None) -> str:
    return await complete(prompt=prompt, system=system)
EOF

cat > "$PROJECT_ROOT/server/mcp_server/handlers/tools.py" << 'EOF'
from typing import Any, Dict
from mcp_server.services.llm_service import answer

async def generate_summary(input_text: str) -> Dict[str, Any]:
    prompt = f"Summarize the following text for enterprise architects:\n\n{input_text}"
    result = await answer(prompt, system="You are an EA assistant.")
    return {"summary": result}

async def suggest_patterns(requirements: str) -> Dict[str, Any]:
    prompt = (
        "Given these enterprise requirements, propose 2-3 suitable architecture patterns "
        "with a short rationale for each:\n\n" + requirements
    )
    result = await answer(prompt, system="You are an EA assistant.")
    return {"patterns": result}
EOF

# Minimal server entry
cat > "$PROJECT_ROOT/server/mcp_server/main.py" << 'EOF'
from http.server import HTTPServer, BaseHTTPRequestHandler

class Health(BaseHTTPRequestHandler):
    def do_GET(self):
        if self.path == "/health":
            self.send_response(200); self.end_headers(); self.wfile.write(b"ok")
            return
        self.send_response(200); self.end_headers(); self.wfile.write(b"EA MCP Server (CPU-only)")

if __name__ == "__main__":
    port = 8000
    httpd = HTTPServer(("0.0.0.0", port), Health)
    print(f"EA MCP Server listening on :{port}")
    httpd.serve_forever()
EOF

# Docker (CPU-only)
cat > "$PROJECT_ROOT/docker-compose.yml" << 'EOF'
services:
  chroma:
    image: chromadb/chroma:1.1.1
    command: ["run","--path","/chroma","--host","0.0.0.0","--port","8001"]
    ports: ["8001:8001"]
    volumes:
      - ./data/chroma:/chroma

  server:
    build: ./server
    environment:
      - MCP_SERVER_HOST=0.0.0.0
      - MCP_SERVER_PORT=8000
      - OLLAMA_HOST=${OLLAMA_HOST:-http://host.docker.internal:11434}
      - OLLAMA_MODEL=${OLLAMA_MODEL:-phi3:mini}
    depends_on: [chroma]
    ports: ["8000:8000"]
    volumes:
      - ./server:/app
      - ./config:/config

  web:
    build: ./clients/web-app
    ports: ["3000:3000"]
    # IMPORTANT: do NOT bind-mount ./clients/web-app here, it overwrites node_modules
    # volumes:
    #   - ./clients/web-app:/app
EOF

cat > "$PROJECT_ROOT/server/Dockerfile" << 'EOF'
FROM python:3.11-slim
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY mcp_server/ ./mcp_server/
ENV PYTHONUNBUFFERED=1
EXPOSE 8000
CMD ["python", "-m", "mcp_server.main"]
EOF

# Web app Dockerfile (if missing)
if [ ! -f "$PROJECT_ROOT/clients/web-app/Dockerfile" ]; then
cat > "$PROJECT_ROOT/clients/web-app/Dockerfile" << 'EOF'
FROM node:18-alpine
WORKDIR /app
COPY package.json package-lock.json* ./
RUN npm install
COPY . .
EXPOSE 3000
CMD ["npm", "start"]
EOF
fi

# Scripts (Windows-friendly)
cat > "$PROJECT_ROOT/scripts/setup.sh" << 'EOF'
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
EOF

cat > "$PROJECT_ROOT/scripts/dev-server.sh" << 'EOF'
#!/usr/bin/env bash
set -euo pipefail
echo "Note: Start Ollama locally first: 'ollama serve' in another terminal."
echo "Then pull the model: 'bash scripts/pull_llm.sh phi3:mini'"
docker compose up --build
EOF

cat > "$PROJECT_ROOT/scripts/install_ollama.sh" << 'EOF'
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
EOF

cat > "$PROJECT_ROOT/scripts/pull_llm.sh" << 'EOF'
#!/usr/bin/env bash
set -euo pipefail
MODEL="${1:-phi3:mini}"
if ! command -v ollama >/dev/null 2>&1; then
  echo "Ollama not found. Install and start it first."; exit 1
fi
echo "Pulling $MODEL ..."
ollama pull "$MODEL"
echo "✅ Model available locally."
EOF

chmod +x "$PROJECT_ROOT/scripts/"*.sh || true

print_success "Windows-friendly scaffold generated."
echo "Next:"
echo "  1) bash scripts/install_ollama.sh   # Windows: download from website"
echo "  2) ollama serve  (leave running)"
echo "  3) bash scripts/pull_llm.sh phi3:mini"
echo "  4) bash scripts/setup.sh"
echo "  5) docker compose up --build"
