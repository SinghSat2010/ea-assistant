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
