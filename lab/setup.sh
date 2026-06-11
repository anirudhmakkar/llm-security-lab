#!/bin/bash
# Pull the model into Ollama after docker compose up
# Run once: bash setup.sh

echo "[*] Pulling llama3.2:3b model into Ollama..."
docker compose exec ollama ollama pull llama3.2:3b
echo "[*] Done. Open http://localhost:5000 to start."
