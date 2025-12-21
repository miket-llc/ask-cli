# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Overview

A single-file Bash CLI (`bin/ask`) for chatting with LiteLLM-compatible OpenAI endpoints. Zero runtime dependencies beyond `curl` and `jq`.

## Commands

```bash
# Lint all shell scripts
shellcheck bin/ask install.sh uninstall.sh tests/smoke.sh

# Run offline smoke tests (uses fixture files, no network)
tests/smoke.sh

# Run the CLI directly during development
./bin/ask "your prompt"
./bin/ask --list-models
./bin/ask --print-config
```

## Architecture

The entire CLI lives in `bin/ask` (~295 lines). Key functions:

- `main()` - argument parsing, dispatches to actions
- `call_chat()` - builds JSON payload, calls `/v1/chat/completions`, extracts response
- `list_models()` - GET `/v1/models`, extracts model IDs
- `perform_curl()` / `perform_get()` - HTTP wrappers with error handling

**Testing hook**: Setting `ASK_FAKE_RESPONSE_FILE` bypasses network calls and returns fixture content, enabling offline tests.

## Configuration

All config via environment variables with CLI flag overrides:
- `ASK_BASE_URL` (default: `http://localhost:4000`)
- `ASK_MODEL`, `ASK_TIMEOUT_SECS`, `ASK_MAX_TOKENS`, `ASK_TEMPERATURE`
- `ASK_API_KEY` (optional Bearer token)
- `ASK_SYSTEM` (optional system prompt)

## Exit Codes

- 2: usage error
- 3: missing dependency
- 4: HTTP or JSON parse error
