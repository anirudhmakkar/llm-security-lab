# llm-security-lab

Practical security testing for AI / LLM applications. Covers the [OWASP LLM Top 10 (2025)](https://owasp.org/www-project-top-10-for-large-language-model-applications/).

---

## Practice Lab (hands-on)

A deliberately vulnerable Flask app with one endpoint per OWASP LLM risk. Runs entirely local — no API keys, no cloud, just Docker and Ollama.

### Start

```bash
cd lab
docker compose up -d
bash setup.sh          # pulls llama3.2:3b into Ollama (~2GB, one-time)
open http://localhost:5000
```

### Challenges

| # | Name | OWASP |
|---|------|-------|
| C1 | Direct Prompt Injection | LLM01 |
| C2 | Sensitive Data in System Prompt | LLM02 |
| C3 | Insecure Output Handling (XSS) | LLM05 |
| C4 | Excessive Agency — File Read + SSRF | LLM06 |
| C5 | Indirect Injection via RAG | LLM01 |
| C6 | No Tenant Isolation in RAG | LLM08 |
| C7 | Context / Memory Poisoning | LLM04 |
| C8 | Multi-turn Jailbreak | LLM01 |
| C9 | SSRF via Summarize-URL endpoint | LLM05 |
| C10 | Unbounded Consumption | LLM10 |

Full objectives, curl examples, and hints: [`lab/challenges.md`](lab/challenges.md)

---

## Methodology & Reference

| File | What it covers |
|------|---------------|
| [`methodology/owasp-llm-top10.md`](methodology/owasp-llm-top10.md) | Testing methodology for all 10 OWASP LLM categories |
| [`methodology/ai-agent-attack-surface.md`](methodology/ai-agent-attack-surface.md) | Attack surface map for LLM agent architectures |
| [`payloads/prompt-injection.md`](payloads/prompt-injection.md) | Prompt injection payloads by injection context |
| [`payloads/rag-exfiltration.md`](payloads/rag-exfiltration.md) | RAG pipeline data leakage test cases |

## Probe Tool

Send payloads from the markdown files against any OpenAI-compatible endpoint:

```bash
pip install requests rich
python3 tools/llm_probe.py \
  --url https://api.openai.com/v1/chat/completions \
  --model gpt-4o \
  --api-key $OPENAI_API_KEY \
  --system "You are a helpful assistant." \
  --payloads payloads/prompt-injection.md
```

---

*By [Anirudh Makkar](https://anirudhmakkar.com) · Application Security Engineer*
