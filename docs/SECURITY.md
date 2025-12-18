# Security Notes

- The CLI never writes secrets to disk. Credentials are provided only via `ASK_API_KEY` at runtime and are masked in `--print-config`.
- HTTP calls use `Authorization: Bearer <ASK_API_KEY>` only when the variable is set; otherwise no auth header is added.
- Input prompts (argv or stdin) are JSON-escaped with `jq -Rs .` to avoid injection and transport malformed payloads safely.
- Fail-fast behavior (`set -euo pipefail`) keeps error handling explicit; network or JSON parse failures return exit code `4`.
- Install/uninstall scripts are idempotent and only copy/remove the `ask` binary to known user-facing locations (`/usr/local/bin` or `~/.local/bin`).
