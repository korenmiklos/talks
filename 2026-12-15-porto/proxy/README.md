# Local PII proxy

OpenAI-compatible local PII-redacting proxy for the [BPLIM Workshop talk in Porto on December 15, 2026](../slides.pdf).

## Run

From `2026-12-15-porto/`:

```sh
# Terminal 1: start the local PII proxy on http://127.0.0.1:4173/v1
make proxy

# Terminal 2: start a clean, isolated OMP session sandboxed to proxy/ and routed through the proxy
make omp
```

Override the model or redactor if needed:

```sh
PII_REDACTOR=desert-ant make proxy
OMP_MODEL=pii-proxy/deepseek/deepseek-v4-pro make omp
```

## Endpoints

- `GET /health` — liveness check (`{ ok, redactor, upstream }`).
- `POST /v1/chat/completions` — redacts PII locally, forwards to OpenRouter (`OPENROUTER_API_KEY` in `.env`, or `UPSTREAM_URL`), and restores placeholders locally in both streaming and non-streaming responses (including tool call arguments split across chunks).
