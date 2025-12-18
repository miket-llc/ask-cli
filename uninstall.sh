#!/usr/bin/env bash
set -euo pipefail

removed=0

remove_bin() {
  local path="$1"
  if [[ -f "$path" ]]; then
    rm -f "$path"
    echo "[uninstall] removed $path"
    removed=1
  fi
}

remove_bin "/usr/local/bin/ask"
if [[ -n "${HOME:-}" ]]; then
  remove_bin "${HOME}/.local/bin/ask"
fi

if [[ "$removed" -eq 0 ]]; then
  echo "[uninstall] no ask binary found" >&2
fi
