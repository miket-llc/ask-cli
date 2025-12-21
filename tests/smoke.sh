#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

models_output=$(ASK_FAKE_RESPONSE_FILE="${ROOT}/tests/fixtures/models.json" "${ROOT}/bin/ask" --list-models)
echo "$models_output" | grep -q "gpt-4o-mini"

chat_output=$(ASK_FAKE_RESPONSE_FILE="${ROOT}/tests/fixtures/chat.json" "${ROOT}/bin/ask" "Hello?")
[[ "$chat_output" == "Fixture reply" ]]

config_output=$("${ROOT}/bin/ask" --print-config)
echo "$config_output" | grep -q "ASK_MODEL"

if ASK_FAKE_RESPONSE_FILE="${ROOT}/tests/fixtures/empty_chat.json" "${ROOT}/bin/ask" "Hi" >/dev/null 2>&1; then
  echo "expected empty response to fail" >&2
  exit 1
fi
