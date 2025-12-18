#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET_NAME="ask"
SOURCE_BIN="${SCRIPT_DIR}/bin/${TARGET_NAME}"

if [[ ! -f "$SOURCE_BIN" ]]; then
  echo "[install] missing binary: $SOURCE_BIN" >&2
  exit 1
fi

install_to() {
  local dir="$1"
  mkdir -p "$dir"
  install -m 0755 "$SOURCE_BIN" "${dir}/${TARGET_NAME}"
  echo "[install] installed to ${dir}/${TARGET_NAME}"
}

if [[ -w /usr/local/bin ]]; then
  install_to /usr/local/bin
elif [[ -d /usr/local/bin && -w /usr/local/bin ]]; then
  install_to /usr/local/bin
elif [[ -n "${HOME:-}" ]]; then
  install_to "${HOME}/.local/bin"
  echo "[install] ensure ${HOME}/.local/bin is in your PATH"
else
  echo "[install] unable to determine install location" >&2
  exit 1
fi
