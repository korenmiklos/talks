# Local PII proxy demo

This is the proxy for the [MEKH talk on December 10, 2026](../index.html).
The presentation can be opened offline in a browser or viewed as a [PDF](../slides.pdf).

The demo starts from this directory. The web UI is at
`http://127.0.0.1:4173/`, and its slides link serves the MEKH deck.

## Run the proxy

```sh
npm ci
PII_REDACTOR=rampart npm start
curl http://127.0.0.1:4173/health
```

Start an isolated Pi session with:

```sh
./.pi/pi
```

This launcher disables `AGENTS.md`, `CLAUDE.md`, and skills while retaining the project privacy prompt.

## Proxy demonstration

`server.mjs` implements the local PII proxy.

- `POST /api/demo` runs local redaction and returns raw, redacted, and restored views.
- `POST /v1/chat/completions` is an OpenAI-compatible proxy for a coding agent and forwards requests to OpenRouter.
- `OPENROUTER_API_KEY` in `.env` enables OpenRouter forwarding; `UPSTREAM_URL` overrides it.
- Langfuse records only the raw request received by the proxy. Inspect the redacted provider request in OpenRouter.
- `PII_REDACTOR=desert-ant` selects the native Desert Ant backend; `PII_REDACTOR=rampart` selects Rampart with its CPU ONNX classifier.
- Both backends use the same proxy contract and restore placeholders locally.
- Request redaction preserves JSON structure and OpenAI tool-call protocol fields.
- Streamed responses and tool arguments are restored locally, including placeholders split across chunks.
