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
