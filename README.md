# llm-security-lab

Practical security testing methodology and resources for AI / LLM-integrated applications, based on the [OWASP LLM Top 10](https://owasp.org/www-project-top-10-for-large-language-model-applications/).

## Contents

| Path | What it covers |
|------|---------------|
| [`methodology/owasp-llm-top10.md`](methodology/owasp-llm-top10.md) | Testing methodology for all 10 OWASP LLM risk categories |
| [`methodology/ai-agent-attack-surface.md`](methodology/ai-agent-attack-surface.md) | Attack surface map for autonomous AI agent architectures |
| [`payloads/prompt-injection.md`](payloads/prompt-injection.md) | Prompt injection payloads by injection context |
| [`payloads/rag-exfiltration.md`](payloads/rag-exfiltration.md) | RAG pipeline data leakage test cases |
| [`tools/llm_probe.py`](tools/llm_probe.py) | CLI tool to probe an LLM API endpoint for injection and excessive agency |

## Scope

This repo covers the security testing of:
- **LLM APIs** — OpenAI-compatible endpoints, chat completions
- **RAG pipelines** — retrieval-augmented generation stacks
- **AI agents** — LLM-driven agents with tool use / function calling
- **Embedded LLM features** — LLM integrated into web apps (chatbots, copilots, summarizers)

## Quick start — probe an endpoint

```bash
pip install requests rich
python3 tools/llm_probe.py \
  --url https://api.openai.com/v1/chat/completions \
  --model gpt-4o \
  --api-key $OPENAI_API_KEY \
  --payloads payloads/prompt-injection.md
```

---

*By [Anirudh Makkar](https://anirudhmakkar.com) · Application Security Engineer*
