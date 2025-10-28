#!/bin/bash

# EA Assistant - Project Scaffolding Script
# This script generates the complete directory structure for the EA Assistant with MCP
# Usage: bash generate_structure.sh /path/to/project

set -e

# Color codes for output
RED='\033[0;31m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Function to print colored output
print_header() {
    echo -e "${BLUE}===================================================${NC}"
    echo -e "${BLUE}$1${NC}"
    echo -e "${BLUE}===================================================${NC}"
}

print_success() {
    echo -e "${GREEN}✓ $1${NC}"
}

print_error() {
    echo -e "${RED}✗ $1${NC}"
}

print_info() {
    echo -e "${YELLOW}ℹ $1${NC}"
}

# Get project root path
PROJECT_ROOT="${1:-.}"

if [ ! -d "$PROJECT_ROOT" ]; then
    mkdir -p "$PROJECT_ROOT"
fi

print_header "EA Assistant - Project Structure Generator"
echo "Creating project structure at: $PROJECT_ROOT"
echo ""

# Root level directories
print_info "Creating root level directories..."
mkdir -p "$PROJECT_ROOT"/{docs,chroma,server,clients,deployment,config,scripts,.github}
print_success "Root directories created"

# ============================================================================
# DOCS DIRECTORY
# ============================================================================
print_info "Setting up /docs directory..."
mkdir -p "$PROJECT_ROOT/docs"
cat > "$PROJECT_ROOT/docs/ARCHITECTURE.md" << 'EOF'
# Architecture Documentation

Reference to the main architecture design document.

See: Architecture & Design Document for complete system architecture.
EOF

cat > "$PROJECT_ROOT/docs/API_SPECIFICATION.md" << 'EOF'
# MCP Server API Specification

## Tools

### search_ea_knowledge
Search the EA knowledge base for relevant documents.

**Parameters:**
- `query`: string - Search query
- `limit`: integer - Max results (default: 10)
- `filters`: object - Additional filters

**Returns:**
- Array of matching documents with relevance scores

### get_architecture_artifact
Retrieve a specific architecture artifact by ID.

**Parameters:**
- `artifact_id`: string - Document ID

**Returns:**
- Document content with metadata

### query_architecture_patterns
Find architecture patterns by type or domain.

**Parameters:**
- `pattern_type`: string - Type of pattern
- `domain`: string - Business domain

**Returns:**
- Array of matching patterns

### get_related_documents
Find contextually related EA documents.

**Parameters:**
- `document_id`: string - Reference document
- `limit`: integer - Max results

**Returns:**
- Array of related documents

## Resources

### ea-documents://all
List all available EA documents.

### ea-documents://{id}
Access specific EA document by ID.

### ea-metadata://index
Access the EA metadata index.

### ea-capabilities://
List available EA query capabilities.

## Prompts

### architecture-review
Template for EA review queries.

### tech-assessment
Template for technology assessment.

### migration-planning
Template for migration strategy planning.
EOF

cat > "$PROJECT_ROOT/docs/DEPLOYMENT.md" << 'EOF'
# Deployment Guide

## Local Development

```bash
docker-compose up
```

## Production Deployment

### Kubernetes
```bash
kubectl apply -f deployment/kubernetes/
```

### Terraform (AWS/Azure/GCP)
```bash
cd deployment/terraform
terraform init
terraform plan
terraform apply
```

## Environment Configuration

See config/ directory for environment-specific settings.
EOF

cat > "$PROJECT_ROOT/docs/DEVELOPMENT.md" << 'EOF'
# Development Setup Guide

## Prerequisites
- Python 3.9+
- Node.js 16+
- Docker & Docker Compose
- Git

## Initial Setup

1. Clone the repository
2. Run setup script: `bash scripts/setup.sh`
3. Create .env files from .env.example templates
4. Start development environment: `bash scripts/dev-server.sh`

## Running Tests

```bash
bash scripts/run-tests.sh
```

## Code Style

- Python: Black, isort, flake8
- JavaScript: ESLint, Prettier
- Run: `bash scripts/format.sh`
EOF

cat > "$PROJECT_ROOT/docs/TROUBLESHOOTING.md" << 'EOF'
# Troubleshooting Guide

## Common Issues

### MCP Server Connection Failed
- Check server is running
- Verify .env configuration
- Review server logs

### Chroma Vector DB Issues
- Ensure Chroma service is accessible
- Check database connection string
- Review vector DB logs

### Authentication Errors
- Verify API keys in .env
- Check token expiration
- Review auth service logs

## Support

For issues, create a GitHub issue with:
- Error message
- Steps to reproduce
- Environment details
- Relevant logs
EOF

print_success "Docs directory setup complete"

# ============================================================================
# CHROMA DIRECTORY (Reference to existing)
# ============================================================================
print_info "Setting up /chroma directory (reference)..."
mkdir -p "$PROJECT_ROOT/chroma"/{data,src}
mkdir -p "$PROJECT_ROOT/chroma/data"/{raw,processed,embeddings}
mkdir -p "$PROJECT_ROOT/chroma/src"/{ingestion,vector_db}

cat > "$PROJECT_ROOT/chroma/README.md" << 'EOF'
# Chroma Data Pipeline

This directory contains the existing data ingestion and vector database setup.

## Structure
- `data/`: Raw and processed documents
- `src/ingestion/`: Data ingestion connectors
- `src/vector_db/`: Chroma database utilities

## Key Files
- `chroma_client.py`: Chroma DB wrapper
- `embeddings.py`: Embedding generation
- `query.py`: Query utilities

The MCP server wraps these utilities to expose EA data.
EOF

print_success "Chroma directory reference created"

# ============================================================================
# SERVER DIRECTORY
# ============================================================================
print_info "Setting up /server directory..."
mkdir -p "$PROJECT_ROOT/server/mcp_server"
mkdir -p "$PROJECT_ROOT/server/mcp_server"/{handlers,services,models,utils,middleware}
mkdir -p "$PROJECT_ROOT/server/tests"/{unit,integration,fixtures}

# Create server structure files
touch "$PROJECT_ROOT/server/mcp_server/__init__.py"
touch "$PROJECT_ROOT/server/mcp_server/main.py"
touch "$PROJECT_ROOT/server/mcp_server/config.py"

touch "$PROJECT_ROOT/server/mcp_server/handlers/__init__.py"
touch "$PROJECT_ROOT/server/mcp_server/handlers/tools.py"
touch "$PROJECT_ROOT/server/mcp_server/handlers/resources.py"
touch "$PROJECT_ROOT/server/mcp_server/handlers/prompts.py"

touch "$PROJECT_ROOT/server/mcp_server/services/__init__.py"
touch "$PROJECT_ROOT/server/mcp_server/services/chroma_service.py"
touch "$PROJECT_ROOT/server/mcp_server/services/search_service.py"
touch "$PROJECT_ROOT/server/mcp_server/services/retrieval_service.py"
touch "$PROJECT_ROOT/server/mcp_server/services/auth_service.py"
touch "$PROJECT_ROOT/server/mcp_server/services/cache_service.py"

touch "$PROJECT_ROOT/server/mcp_server/models/__init__.py"
touch "$PROJECT_ROOT/server/mcp_server/models/requests.py"
touch "$PROJECT_ROOT/server/mcp_server/models/responses.py"
touch "$PROJECT_ROOT/server/mcp_server/models/ea_entities.py"

touch "$PROJECT_ROOT/server/mcp_server/utils/__init__.py"
touch "$PROJECT_ROOT/server/mcp_server/utils/logging_config.py"
touch "$PROJECT_ROOT/server/mcp_server/utils/metrics.py"
touch "$PROJECT_ROOT/server/mcp_server/utils/helpers.py"

touch "$PROJECT_ROOT/server/mcp_server/middleware/__init__.py"
touch "$PROJECT_ROOT/server/mcp_server/middleware/auth.py"
touch "$PROJECT_ROOT/server/mcp_server/middleware/logging.py"
touch "$PROJECT_ROOT/server/mcp_server/middleware/error_handler.py"

# Test files
touch "$PROJECT_ROOT/server/tests/__init__.py"
touch "$PROJECT_ROOT/server/tests/conftest.py"
touch "$PROJECT_ROOT/server/tests/unit/__init__.py"
touch "$PROJECT_ROOT/server/tests/unit/test_search_service.py"
touch "$PROJECT_ROOT/server/tests/unit/test_retrieval_service.py"
touch "$PROJECT_ROOT/server/tests/unit/test_tools.py"
touch "$PROJECT_ROOT/server/tests/integration/__init__.py"
touch "$PROJECT_ROOT/server/tests/integration/test_mcp_server.py"
touch "$PROJECT_ROOT/server/tests/integration/test_chroma_integration.py"
touch "$PROJECT_ROOT/server/tests/integration/test_end_to_end.py"
touch "$PROJECT_ROOT/server/tests/fixtures/__init__.py"
touch "$PROJECT_ROOT/server/tests/fixtures/mock_data.py"
touch "$PROJECT_ROOT/server/tests/fixtures/sample_documents.py"
touch "$PROJECT_ROOT/server/tests/fixtures/test_chroma_db.py"

# Server config files
cat > "$PROJECT_ROOT/server/requirements.txt" << 'EOF'
# MCP Server Dependencies
mcp==0.1.0
pydantic==2.0+
python-dotenv==1.0+
requests==2.31+
# Chroma integration
chromadb==0.3+
# LLM/Embeddings
openai==1.0+
# Async support
asyncio==3.4+
# Logging
python-json-logger==2.0+
# Caching
cachetools==5.3+
EOF

cat > "$PROJECT_ROOT/server/requirements-dev.txt" << 'EOF'
-r requirements.txt
pytest==7.4+
pytest-asyncio==0.21+
pytest-cov==4.1+
black==23.7+
isort==5.12+
flake8==6.0+
mypy==1.4+
EOF

cat > "$PROJECT_ROOT/server/.env.example" << 'EOF'
# MCP Server Configuration
MCP_SERVER_HOST=0.0.0.0
MCP_SERVER_PORT=8000
MCP_SERVER_DEBUG=false

# Chroma Vector DB
CHROMA_URL=http://localhost:8001
CHROMA_API_KEY=your_api_key_here

# Authentication
AUTH_ENABLED=true
AUTH_SECRET=your_secret_key
API_KEY=your_api_key

# OpenAI/Embeddings
OPENAI_API_KEY=your_openai_key
EMBEDDING_MODEL=text-embedding-3-small

# Logging
LOG_LEVEL=INFO
LOG_FORMAT=json

# Caching
CACHE_TTL=3600
EOF

cat > "$PROJECT_ROOT/server/Dockerfile" << 'EOF'
FROM python:3.11-slim

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY mcp_server/ ./mcp_server/
COPY config/ ../config/

ENV PYTHONUNBUFFERED=1

EXPOSE 8000

CMD ["python", "-m", "mcp_server.main"]
EOF

cat > "$PROJECT_ROOT/server/README.md" << 'EOF'
# EA MCP Server

The Model Context Protocol server that exposes Enterprise Architecture data.

## Setup

1. Install dependencies:
```bash
pip install -r requirements.txt
```

2. Configure environment:
```bash
cp .env.example .env
# Edit .env with your settings
```

3. Run the server:
```bash
python -m mcp_server.main
```

## Docker

Build and run:
```bash
docker build -t ea-mcp-server .
docker run -p 8000:8000 --env-file .env ea-mcp-server
```

## Testing

```bash
pytest tests/
```

## API Documentation

See docs/API_SPECIFICATION.md for complete API details.
EOF

print_success "Server directory setup complete"

# ============================================================================
# CLIENTS DIRECTORY
# ============================================================================
print_info "Setting up /clients directory..."

# Web App
mkdir -p "$PROJECT_ROOT/clients/web-app"/{public,src,tests}
mkdir -p "$PROJECT_ROOT/clients/web-app/src"/{components,hooks,services,context,pages,styles,utils}

touch "$PROJECT_ROOT/clients/web-app/public/index.html"
touch "$PROJECT_ROOT/clients/web-app/src/App.jsx"
touch "$PROJECT_ROOT/clients/web-app/src/index.jsx"

touch "$PROJECT_ROOT/clients/web-app/src/components/ChatInterface.jsx"
touch "$PROJECT_ROOT/clients/web-app/src/components/QueryInput.jsx"
touch "$PROJECT_ROOT/clients/web-app/src/components/ResultsDisplay.jsx"
touch "$PROJECT_ROOT/clients/web-app/src/components/Sidebar.jsx"
touch "$PROJECT_ROOT/clients/web-app/src/components/DocumentViewer.jsx"

touch "$PROJECT_ROOT/clients/web-app/src/hooks/useMCPClient.js"
touch "$PROJECT_ROOT/clients/web-app/src/hooks/useEAQuery.js"
touch "$PROJECT_ROOT/clients/web-app/src/hooks/useAuth.js"

touch "$PROJECT_ROOT/clients/web-app/src/services/mcpClient.js"
touch "$PROJECT_ROOT/clients/web-app/src/services/api.js"
touch "$PROJECT_ROOT/clients/web-app/src/services/storage.js"

touch "$PROJECT_ROOT/clients/web-app/src/context/AppContext.js"
touch "$PROJECT_ROOT/clients/web-app/src/context/AuthContext.js"

touch "$PROJECT_ROOT/clients/web-app/src/pages/HomePage.jsx"
touch "$PROJECT_ROOT/clients/web-app/src/pages/SearchPage.jsx"
touch "$PROJECT_ROOT/clients/web-app/src/pages/DocumentsPage.jsx"
touch "$PROJECT_ROOT/clients/web-app/src/pages/SettingsPage.jsx"

touch "$PROJECT_ROOT/clients/web-app/src/styles/App.css"
touch "$PROJECT_ROOT/clients/web-app/src/styles/variables.css"

touch "$PROJECT_ROOT/clients/web-app/src/utils/formatters.js"
touch "$PROJECT_ROOT/clients/web-app/src/utils/validators.js"
touch "$PROJECT_ROOT/clients/web-app/src/utils/helpers.js"

touch "$PROJECT_ROOT/clients/web-app/tests/components.test.jsx"
touch "$PROJECT_ROOT/clients/web-app/tests/hooks.test.js"
touch "$PROJECT_ROOT/clients/web-app/tests/services.test.js"

cat > "$PROJECT_ROOT/clients/web-app/package.json" << 'EOF'
{
  "name": "ea-assistant-web",
  "version": "1.0.0",
  "description": "EA Assistant Web Application",
  "main": "src/index.jsx",
  "scripts": {
    "start": "react-scripts start",
    "build": "react-scripts build",
    "test": "react-scripts test",
    "eject": "react-scripts eject",
    "lint": "eslint src/",
    "format": "prettier --write src/"
  },
  "dependencies": {
    "react": "^18.2.0",
    "react-dom": "^18.2.0",
    "axios": "^1.5.0"
  },
  "devDependencies": {
    "react-scripts": "5.0.1",
    "eslint": "^8.0.0",
    "prettier": "^3.0.0"
  }
}
EOF

cat > "$PROJECT_ROOT/clients/web-app/.env.example" << 'EOF'
REACT_APP_MCP_SERVER_URL=http://localhost:8000
REACT_APP_API_BASE_URL=http://localhost:8000/api
REACT_APP_DEBUG=false
EOF

cat > "$PROJECT_ROOT/clients/web-app/README.md" << 'EOF'
# EA Assistant Web Application

React-based web interface for the EA Assistant.

## Setup

```bash
npm install
npm start
```

## Build

```bash
npm run build
```

## Testing

```bash
npm test
```

## Configuration

Copy .env.example to .env and configure endpoints.
EOF

# Chatbot
mkdir -p "$PROJECT_ROOT/clients/chatbot/src"/{handlers,mcp_client,formatters,utils}
mkdir -p "$PROJECT_ROOT/clients/chatbot/tests"

touch "$PROJECT_ROOT/clients/chatbot/src/__init__.py"
touch "$PROJECT_ROOT/clients/chatbot/src/main.py"
touch "$PROJECT_ROOT/clients/chatbot/src/config.py"

touch "$PROJECT_ROOT/clients/chatbot/src/handlers/__init__.py"
touch "$PROJECT_ROOT/clients/chatbot/src/handlers/message_handler.py"
touch "$PROJECT_ROOT/clients/chatbot/src/handlers/command_handler.py"
touch "$PROJECT_ROOT/clients/chatbot/src/handlers/callback_handler.py"

touch "$PROJECT_ROOT/clients/chatbot/src/mcp_client/__init__.py"
touch "$PROJECT_ROOT/clients/chatbot/src/mcp_client/client.py"
touch "$PROJECT_ROOT/clients/chatbot/src/mcp_client/async_wrapper.py"

touch "$PROJECT_ROOT/clients/chatbot/src/formatters/__init__.py"
touch "$PROJECT_ROOT/clients/chatbot/src/formatters/slack_formatter.py"
touch "$PROJECT_ROOT/clients/chatbot/src/formatters/teams_formatter.py"
touch "$PROJECT_ROOT/clients/chatbot/src/formatters/text_formatter.py"

touch "$PROJECT_ROOT/clients/chatbot/src/utils/__init__.py"
touch "$PROJECT_ROOT/clients/chatbot/src/utils/logging_config.py"
touch "$PROJECT_ROOT/clients/chatbot/src/utils/helpers.py"

touch "$PROJECT_ROOT/clients/chatbot/tests/test_handlers.py"
touch "$PROJECT_ROOT/clients/chatbot/tests/test_formatters.py"
touch "$PROJECT_ROOT/clients/chatbot/tests/test_integration.py"

cat > "$PROJECT_ROOT/clients/chatbot/requirements.txt" << 'EOF'
slack-sdk==3.23+
python-dotenv==1.0+
requests==2.31+
EOF

cat > "$PROJECT_ROOT/clients/chatbot/.env.example" << 'EOF'
SLACK_BOT_TOKEN=xoxb-your-token
SLACK_SIGNING_SECRET=your-secret
MCP_SERVER_URL=http://localhost:8000
EOF

cat > "$PROJECT_ROOT/clients/chatbot/README.md" << 'EOF'
# EA Assistant Chatbot

Slack/Teams chatbot integration for the EA Assistant.

## Setup

```bash
pip install -r requirements.txt
cp .env.example .env
# Configure your bot tokens
python src/main.py
```

## Testing

```bash
pytest tests/
```
EOF

# CLI
mkdir -p "$PROJECT_ROOT/clients/cli/src/commands"
mkdir -p "$PROJECT_ROOT/clients/cli/tests"

touch "$PROJECT_ROOT/clients/cli/src/__init__.py"
touch "$PROJECT_ROOT/clients/cli/src/cli.py"
touch "$PROJECT_ROOT/clients/cli/src/commands/__init__.py"
touch "$PROJECT_ROOT/clients/cli/src/commands/search.py"
touch "$PROJECT_ROOT/clients/cli/src/commands/list.py"
touch "$PROJECT_ROOT/clients/cli/src/commands/config.py"

touch "$PROJECT_ROOT/clients/cli/tests/test_cli.py"

cat > "$PROJECT_ROOT/clients/cli/requirements.txt" << 'EOF'
click==8.1+
requests==2.31+
python-dotenv==1.0+
rich==13.5+
EOF

cat > "$PROJECT_ROOT/clients/cli/README.md" << 'EOF'
# EA Assistant CLI

Command-line interface for the EA Assistant (for developers).

## Installation

```bash
pip install -r requirements.txt
```

## Usage

```bash
python -m cli search "query"
python -m cli list documents
python -m cli config set server_url http://localhost:8000
```
EOF

print_success "Clients directory setup complete"

# ============================================================================
# DEPLOYMENT DIRECTORY
# ============================================================================
print_info "Setting up /deployment directory..."

mkdir -p "$PROJECT_ROOT/deployment"/{docker,kubernetes,terraform,helm,scripts}

# Docker
cat > "$PROJECT_ROOT/deployment/docker/docker-compose.dev.yml" << 'EOF'
version: '3.8'

services:
  chroma:
    image: chromadb/chroma:latest
    ports:
      - "8001:8001"
    volumes:
      - chroma_data:/chroma/data

  mcp-server:
    build:
      context: ../../server
      dockerfile: Dockerfile
    ports:
      - "8000:8000"
    environment:
      - CHROMA_URL=http://chroma:8001
      - LOG_LEVEL=DEBUG
    depends_on:
      - chroma
    volumes:
      - ../../server:/app

  web-app:
    build:
      context: ../../clients/web-app
      dockerfile: Dockerfile
    ports:
      - "3000:3000"
    environment:
      - REACT_APP_MCP_SERVER_URL=http://localhost:8000

volumes:
  chroma_data:
EOF

mkdir -p "$PROJECT_ROOT/deployment/kubernetes"
cat > "$PROJECT_ROOT/deployment/kubernetes/namespace.yaml" << 'EOF'
apiVersion: v1
kind: Namespace
metadata:
  name: ea-assistant
EOF

cat > "$PROJECT_ROOT/deployment/kubernetes/README.md" << 'EOF'
# Kubernetes Deployment

Deploy EA Assistant to Kubernetes cluster.

```bash
kubectl apply -f namespace.yaml
kubectl apply -f server-deployment.yaml
kubectl apply -f web-deployment.yaml
```
EOF

mkdir -p "$PROJECT_ROOT/deployment/terraform"
cat > "$PROJECT_ROOT/deployment/terraform/main.tf" << 'EOF'
terraform {
  required_version = ">= 1.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

# Add your infrastructure code here
EOF

cat > "$PROJECT_ROOT/deployment/terraform/variables.tf" << 'EOF'
variable "aws_region" {
  description = "AWS region"
  default     = "us-east-1"
}

variable "environment" {
  description = "Environment name"
  default     = "dev"
}
EOF

mkdir -p "$PROJECT_ROOT/deployment/scripts"
cat > "$PROJECT_ROOT/deployment/scripts/deploy.sh" << 'EOF'
#!/bin/bash
echo "Deploying EA Assistant..."
# Add deployment logic here
EOF
chmod +x "$PROJECT_ROOT/deployment/scripts/deploy.sh"

cat > "$PROJECT_ROOT/deployment/README.md" << 'EOF'
# Deployment

Infrastructure and deployment configurations for EA Assistant.

## Directories

- `docker/`: Docker and Docker Compose configurations
- `kubernetes/`: Kubernetes manifests
- `terraform/`: Infrastructure as Code (AWS/Azure/GCP)
- `helm/`: Helm charts for Kubernetes
- `scripts/`: Deployment automation scripts

## Quick Start

### Local Development
```bash
docker-compose -f docker/docker-compose.dev.yml up
```

### Production Deployment
```bash
cd terraform
terraform apply
```
EOF

print_success "Deployment directory setup complete"

# ============================================================================
# CONFIG DIRECTORY
# ============================================================================
print_info "Setting up /config directory..."

cat > "$PROJECT_ROOT/config/development.yaml" << 'EOF'
# Development Environment Configuration

server:
  host: localhost
  port: 8000
  debug: true

chroma:
  url: http://localhost:8001
  timeout: 30

logging:
  level: DEBUG
  format: verbose
EOF

cat > "$PROJECT_ROOT/config/production.yaml" << 'EOF'
# Production Environment Configuration

server:
  host: 0.0.0.0
  port: 8000
  debug: false

chroma:
  url: ${CHROMA_URL}
  timeout: 30

logging:
  level: INFO
  format: json
EOF

cat > "$PROJECT_ROOT/config/logging.yaml" << 'EOF'
# Logging Configuration

version: 1
disable_existing_loggers: false

formatters:
  simple:
    format: '%(asctime)s - %(name)s - %(levelname)s - %(message)s'
  json:
    format: '{"timestamp": "%(asctime)s", "level": "%(levelname)s", "message": "%(message)s"}'

handlers:
  console:
    class: logging.StreamHandler
    level: DEBUG
    formatter: simple

  file:
    class: logging.FileHandler
    level: INFO
    filename: logs/app.log
    formatter: json

root:
  level: INFO
  handlers: [console, file]
EOF

cat > "$PROJECT_ROOT/config/README.md" << 'EOF'
# Configuration

Environment-specific configuration files.

- `development.yaml`: Development settings
- `production.yaml`: Production settings
- `logging.yaml`: Logging configuration
- `security.yaml`: Security policies

Load appropriate config based on environment variable: `APP_ENV`
EOF

print_success "Config directory setup complete"

# ============================================================================
# SCRIPTS DIRECTORY
# ============================================================================
print_info "Setting up /scripts directory..."

cat > "$PROJECT_ROOT/scripts/setup.sh" << 'EOF'
#!/bin/bash
set -e

echo "Setting up EA Assistant project..."

# Create virtual environments
echo "Creating Python virtual environment..."
python3 -m venv server/venv
python3 -m venv clients/chatbot/venv
python3 -m venv clients/cli/venv

# Activate and install dependencies
echo "Installing Python dependencies..."
source server/venv/bin/activate
pip install -r server/requirements-dev.txt
deactivate

# Setup Node.js
echo "Installing Node.js dependencies..."
cd clients/web-app
npm install
cd ../../

# Copy environment files
echo "Setting up environment files..."
cp server/.env.example server/.env
cp clients/web-app/.env.example clients/web-app/.env
cp clients/chatbot/.env.example clients/chatbot/.env

echo "Setup complete! Next steps:"
echo "1. Edit .env files with your configuration"
echo "2. Run: bash scripts/dev-server.sh"
EOF
chmod +x "$PROJECT_ROOT/scripts/setup.sh"

cat > "$PROJECT_ROOT/scripts/install-dependencies.sh" << 'EOF'
#!/bin/bash
set -e

echo "Installing all dependencies..."

cd server
pip install -r requirements-dev.txt
cd ..

cd clients/web-app
npm install
cd ../../

cd clients/chatbot
pip install -r requirements.txt
cd ../../

cd clients/cli
pip install -r requirements.txt
cd ../../

echo "Dependencies installed!"
EOF
chmod +x "$PROJECT_ROOT/scripts/install-dependencies.sh"

cat > "$PROJECT_ROOT/scripts/run-tests.sh" << 'EOF'
#!/bin/bash
set -e

echo "Running all tests..."

echo "Testing MCP Server..."
cd server
pytest tests/ --cov=mcp_server --cov-report=term-plus
cd ..

echo "Testing Chatbot..."
cd clients/chatbot
pytest tests/
cd ../../

echo "Testing Web App..."
cd clients/web-app
npm test -- --coverage --watchAll=false
cd ../../

echo "All tests passed!"
EOF
chmod +x "$PROJECT_ROOT/scripts/run-tests.sh"

cat > "$PROJECT_ROOT/scripts/lint.sh" << 'EOF'
#!/bin/bash
set -e

echo "Running linting checks..."

echo "Linting Python files..."
cd server
black --check mcp_server/
isort --check-only mcp_server/
flake8 mcp_server/
cd ..

echo "Linting JavaScript files..."
cd clients/web-app
npm run lint
cd ../../

echo "All linting checks passed!"
EOF
chmod +x "$PROJECT_ROOT/scripts/lint.sh"

cat > "$PROJECT_ROOT/scripts/format.sh" << 'EOF'
#!/bin/bash
set -e

echo "Formatting code..."

echo "Formatting Python files..."
cd server
black mcp_server/
isort mcp_server/
cd ..

echo "Formatting JavaScript files..."
cd clients/web-app
npm run format
cd ../../

echo "Code formatted!"
EOF
chmod +x "$PROJECT_ROOT/scripts/format.sh"

cat > "$PROJECT_ROOT/scripts/dev-server.sh" << 'EOF'
#!/bin/bash
set -e

echo "Starting development environment..."

# Check if Docker is running
if ! command -v docker &> /dev/null; then
    echo "Docker is not installed or not in PATH"
    exit 1
fi

echo "Starting Docker Compose..."
docker-compose -f deployment/docker/docker-compose.dev.yml up

echo "Development environment is running!"
echo "MCP Server: http://localhost:8000"
echo "Web App: http://localhost:3000"
echo "Chroma DB: http://localhost:8001"
EOF
chmod +x "$PROJECT_ROOT/scripts/dev-server.sh"

print_success "Scripts directory setup complete"

# ============================================================================
# GITHUB WORKFLOWS
# ============================================================================
print_info "Setting up /.github/workflows directory..."

mkdir -p "$PROJECT_ROOT/.github/workflows"

cat > "$PROJECT_ROOT/.github/workflows/ci.yml" << 'EOF'
name: CI

on:
  push:
    branches: [ main, develop ]
  pull_request:
    branches: [ main, develop ]

jobs:
  test:
    runs-on: ubuntu-latest
    strategy:
      matrix:
        python-version: ['3.9', '3.10', '3.11']
    
    steps:
    - uses: actions/checkout@v3
    - name: Set up Python
      uses: actions/setup-python@v4
      with:
        python-version: ${{ matrix.python-version }}
    - name: Install dependencies
      run: bash scripts/install-dependencies.sh
    - name: Run tests
      run: bash scripts/run-tests.sh
    - name: Run linting
      run: bash scripts/lint.sh
EOF

mkdir -p "$PROJECT_ROOT/.github/ISSUE_TEMPLATE"
cat > "$PROJECT_ROOT/.github/ISSUE_TEMPLATE/bug_report.md" << 'EOF'
---
name: Bug Report
about: Report a bug
---

## Describe the bug
A clear description of what the bug is.

## To Reproduce
Steps to reproduce the behavior:
1. Go to '...'
2. Run command '...'
3. Click on '...'
4. See error

## Expected behavior
A clear and concise description of what you expected to happen.

## Screenshots / Logs
If applicable, add screenshots or paste logs to help explain your problem.


## Environment (please complete the following information):
- OS: [e.g. macOS 14.5, Ubuntu 22.04]
- MCP Server version: [e.g. 0.1.0]
- Web App version: [e.g. 1.0.0]
- Chroma DB version / endpoint: [e.g. chroma 0.4.x / http://localhost:8001]
- Config: dev / prod
- Other:

## Additional context
Add any other context about the problem here.
EOF

# Feature request template
cat > "$PROJECT_ROOT/.github/ISSUE_TEMPLATE/feature_request.md" << 'EOF'
---
name: Feature Request
about: Suggest an idea for the EA Assistant
title: "[Feature]: "
labels: enhancement
assignees: ""
---

## Summary
What would you like to see added or improved?

## Motivation / Use case
Why is this useful? Which user(s) or workflow(s) does this help?

## Proposed solution
Describe the solution you'd like. If relevant, reference MCP tools/resources/prompts to change.

## Alternatives considered
Any alternative solutions or features you've considered.

## Additional context
Add any other context, diagrams, or references here.
EOF

# Pull request template
cat > "$PROJECT_ROOT/.github/PULL_REQUEST_TEMPLATE.md" << 'EOF'
## Summary
Describe the change and the problem it solves.

## Type of change
- [ ] Bug fix
- [ ] New feature
- [ ] Breaking change
- [ ] Documentation
- [ ] CI/CD

## Related issues
Closes #

## How Has This Been Tested?
- [ ] Unit tests
- [ ] Integration tests
- [ ] Manual

## Checklist
- [ ] I ran `bash scripts/lint.sh`
- [ ] I added/updated tests
- [ ] I updated docs where needed
EOF

# Repo hygiene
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

# Root README (if missing)
if [ ! -f "$PROJECT_ROOT/README.md" ]; then
cat > "$PROJECT_ROOT/README.md" << 'EOF'
# Enterprise Architecture Assistant (MCP)

MCP-based EA Assistant exposing EA knowledge via tools/resources/prompts and clients (Web, Chatbot, CLI).

- MCP Server (Python) → Chroma Vector DB
- Clients: Web, Chatbot, CLI
- Deployment: Docker/K8s/Terraform

See docs/ and server/ README for details.
EOF
fi

# Useful .gitignore files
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

# Ensure logs dir referenced by logging.yaml exists
mkdir -p "$PROJECT_ROOT/logs"

# Web App Dockerfile (compose references it)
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

# Minimal server entry to avoid import errors (if user hasn't added code yet)
if ! grep -q "if __name__ == \"__main__\"" "$PROJECT_ROOT/server/mcp_server/main.py" 2>/dev/null; then
cat > "$PROJECT_ROOT/server/mcp_server/main.py" << 'EOF'
from http.server import HTTPServer, BaseHTTPRequestHandler

class Health(BaseHTTPRequestHandler):
    def do_GET(self):
        if self.path == "/health":
            self.send_response(200)
            self.end_headers()
            self.wfile.write(b"ok")
        else:
            self.send_response(200)
            self.end_headers()
            self.wfile.write(b"EA MCP Server placeholder")

if __name__ == "__main__":
    port = 8000
    httpd = HTTPServer(("0.0.0.0", port), Health)
    print(f"EA MCP Server placeholder listening on :{port}")
    httpd.serve_forever()
EOF
fi

print_success "GitHub templates, repo metadata, and missing Dockerfile added"
print_header "All done! ✅ Your EA Assistant scaffold is complete."
echo "Next steps:"
echo "1) bash scripts/setup.sh"
echo "2) bash scripts/dev-server.sh  # opens Chroma, MCP server, and Web app"
# (END OF REPLACEMENT)

# =======================
# CPU-ONLY, FREE LLM (OLLAMA) INTEGRATION
# =======================

print_header "Configuring CPU-only local LLM (Ollama) — no paid API keys required"

# -------- LLM env & config --------
mkdir -p "$PROJECT_ROOT/server" "$PROJECT_ROOT/config" "$PROJECT_ROOT/scripts"

# Update requirements to avoid paid SDKs and use httpx for local REST calls
cat > "$PROJECT_ROOT/server/requirements.txt" << 'EOF'
# Core
pydantic>=2
python-dotenv>=1
httpx>=0.27
uvloop>=0.20; platform_system!="Windows"

# Storage / vector (already referenced in your scaffold; keep if you’re using Chroma)
chromadb>=0.5

# Testing / tooling
pytest>=8
pytest-asyncio>=0.23
pytest-cov>=5
black>=24
isort>=5.13
flake8>=7
mypy>=1.11
python-json-logger>=2
EOF

# LLM config defaults to Ollama on localhost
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
OLLAMA_MODEL=llama3.1:8b-instruct

# (Optional) Embeddings — if you want local too, you can embed via the same model
EMBEDDINGS_PROVIDER=none
EOF

# If .env doesn’t exist, seed it
if [ ! -f "$PROJECT_ROOT/server/.env" ]; then
  cp "$PROJECT_ROOT/server/.env.example" "$PROJECT_ROOT/server/.env"
fi

# -------- Simple Ollama client (local REST) --------
mkdir -p "$PROJECT_ROOT/server/mcp_server/utils"
cat > "$PROJECT_ROOT/server/mcp_server/utils/llm_client.py" << 'EOF'
import os
import httpx
from typing import AsyncGenerator, Dict, Any

OLLAMA_HOST = os.getenv("OLLAMA_HOST", "http://localhost:11434")
OLLAMA_MODEL = os.getenv("OLLAMA_MODEL", "llama3.1:8b-instruct")

# Non-streaming generate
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

# Streaming generate (yield tokens)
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
                    chunk = httpx.Response(200, text=line).json()
                except Exception:
                    continue
                token = chunk.get("response")
                if token:
                    yield token
EOF

# -------- Minimal service wrapper used by handlers --------
mkdir -p "$PROJECT_ROOT/server/mcp_server/services"
cat > "$PROJECT_ROOT/server/mcp_server/services/llm_service.py" << 'EOF'
from . import __init__  # noqa: F401
from mcp_server.utils.llm_client import complete

async def answer(prompt: str, system: str | None = None) -> str:
    return await complete(prompt=prompt, system=system)
EOF

# -------- Handlers that call the LLM (stubs) --------
# These wire into your MCP tools/resources/prompts without needing paid APIs.
mkdir -p "$PROJECT_ROOT/server/mcp_server/handlers"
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

# -------- CPU-only docker-compose (NO GPU flags) --------
cat > "$PROJECT_ROOT/docker-compose.yml" << 'EOF'
version: "3.9"
services:
  chroma:
    image: chromadb/chroma:0.5
    command: ["--host", "0.0.0.0", "--port", "8001"]
    ports: ["8001:8001"]
    volumes:
      - ./data/chroma:/chroma
  server:
    build: ./server
    environment:
      - MCP_SERVER_HOST=0.0.0.0
      - MCP_SERVER_PORT=8000
      - OLLAMA_HOST=${OLLAMA_HOST:-http://host.docker.internal:11434}
      - OLLAMA_MODEL=${OLLAMA_MODEL:-llama3.1:8b-instruct}
    depends_on:
      - chroma
    ports: ["8000:8000"]
    volumes:
      - ./server:/app
      - ./config:/config
  web:
    build: ./clients/web-app
    ports: ["3000:3000"]
    volumes:
      - ./clients/web-app:/app
# Optional: run Ollama in Docker (CPU); alternatively install on host with scripts below
#  ollama:
#    image: ollama/ollama:latest
#    ports: ["11434:11434"]
#    volumes:
#      - ./data/ollama:/root/.ollama
#    restart: unless-stopped
EOF

# -------- Server Dockerfile (CPU-only) --------
mkdir -p "$PROJECT_ROOT/server"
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

# -------- Web app Dockerfile (for completeness) --------
mkdir -p "$PROJECT_ROOT/clients/web-app"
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

# -------- Minimal server entry (healthcheck) --------
mkdir -p "$PROJECT_ROOT/server/mcp_server"
if ! grep -q "def do_GET" "$PROJECT_ROOT/server/mcp_server/main.py" 2>/dev/null; then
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
fi

# -------- Helper scripts: install + pull model + dev run --------
mkdir -p "$PROJECT_ROOT/scripts"

cat > "$PROJECT_ROOT/scripts/install_ollama.sh" << 'EOF'
#!/usr/bin/env bash
set -euo pipefail
OS=$(uname -s || true)
case "$OS" in
  Darwin)
    if ! command -v brew >/dev/null 2>&1; then echo "Install Homebrew first: https://brew.sh"; exit 1; fi
    brew install --cask ollama
    ;;
  Linux)
    curl -fsSL https://ollama.com/install.sh | sh
    ;;
  *)
    echo "Unsupported OS: $OS"; exit 1;;
esac
echo "✅ Ollama installed. Start it (if not already) and keep it running."
EOF
chmod +x "$PROJECT_ROOT/scripts/install_ollama.sh"

cat > "$PROJECT_ROOT/scripts/pull_llm.sh" << 'EOF'
#!/usr/bin/env bash
set -euo pipefail
MODEL="${1:-llama3.1:8b-instruct}"
if ! command -v ollama >/dev/null 2>&1; then
  echo "Ollama not found. Run scripts/install_ollama.sh first."; exit 1
fi
echo "Pulling $MODEL (CPU quant will be used automatically if needed)..."
ollama pull "$MODEL"
echo "✅ Model available locally."
EOF
chmod +x "$PROJECT_ROOT/scripts/pull_llm.sh"

# Update dev-server script to print CPU endpoints and remind about Ollama
if [ -f "$PROJECT_ROOT/scripts/dev-server.sh" ]; then
  sed -i.bak '1i\
echo "Note: Start Ollama locally first: ollama serve  (or have the app running)"\
' "$PROJECT_ROOT/scripts/dev-server.sh" || true
fi

# -------- Finish any missing GitHub templates --------
mkdir -p "$PROJECT_ROOT/.github/ISSUE_TEMPLATE"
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
EOF
