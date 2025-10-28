from mcp_server.utils.llm_client import complete

async def answer(prompt: str, system: str | None = None) -> str:
    return await complete(prompt=prompt, system=system)
